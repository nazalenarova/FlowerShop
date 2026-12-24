using FlowerShop.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Shapes;

namespace FlowerShop
{
    public partial class RegistrationWindow : Window
    {
        FlowerShopContext db = new FlowerShopContext();

        public RegistrationWindow()
        {
            InitializeComponent();
        }

        // Обработка флажка "Нет квартиры"
        private void NoApartmentCheckBox_Click(object sender,
            RoutedEventArgs e)
        {
            if (NoApartmentCheckBox.IsChecked == true)
            {
                ApartmentTextBox.Clear();
                ApartmentTextBox.IsEnabled = false;
            }
            else
            {
                ApartmentTextBox.IsEnabled = true;
            }
        }

        // Проверка символов телефона
        private void NumberTextBox_TextChanged(object sender,
            TextChangedEventArgs e)
        {
            TextBox textBox = (TextBox)sender;

            foreach (char symbol in textBox.Text)
            {
                if (symbol < '0' || symbol > '9')
                {
                    textBox.Text = textBox.Text.Replace(symbol.ToString(), "");
                    textBox.CaretIndex = textBox.Text.Length;
                    return;
                }
            }
        }

        private void RegistrationButton_Click(object sender,
            RoutedEventArgs e)
        {
            // Получение данных из полей
            string name = NameTextBox.Text.Trim();
            string login = LoginTextBox.Text.Trim();
            string password = PasswordBox.Password;
            string phone = PhoneTextBox.Text;
            string street = StreetTextBox.Text.Trim();
            string house = HouseTextBox.Text.Trim();
            string apartment = ApartmentTextBox.Text.Trim();

            // Проверка заполнения
            if (name == "" || login == "" ||
                string.IsNullOrWhiteSpace(password) ||
                street == "" || house == "" || phone == "")
            {
                MessageBox.Show("Заполните все обязательные поля");
                return;
            }

            // Проверка уникальности логина
            if (db.Users.Any(u => u.Login == login))
            {
                MessageBox.Show("Такой логин уже существует");
                return;
            }

            // Проверка длины телефона
            if (phone.Length != 10)
            {
                MessageBox.Show("Введите 10 цифр номера телефона");
                return;
            }

            // Шаблон телефона
            phone = phone.Insert(3, " ");
            phone = phone.Insert(7, "-");
            phone = phone.Insert(10, "-");

            // Начало номера с +7
            phone = "+7 " + phone;

            // Проверка названия улицы
            if (!street.Any(char.IsLetter) || street.Contains(","))
            {
                MessageBox.Show("Введите корректное название улицы");
                return;
            }

            // Проверка номера дома
            if (!int.TryParse(house, out int houseNumber) || houseNumber <= 0)
            {
                MessageBox.Show("Введите корректный номер дома");
                return;
            }

            // собираем адрес
            string address = "ул. " + street + ", д. " + houseNumber;

            // Если квартира есть, то проверяем ее номер
            if (NoApartmentCheckBox.IsChecked == false)
            {
                if (!int.TryParse(apartment, out int apartmentNumber) ||
                    apartmentNumber <= 0)
                {
                    MessageBox.Show("Введите корректный номер квартиры");
                    return;
                }

                address += ", кв. " + apartmentNumber;
            }

            // Создание нового пользователя
            User user = new User();

            user.Name = name;
            user.Login = login;
            user.Password = password;
            user.Phone = phone;
            user.Address = address;

            // Сохранение пользователя в БД
            db.Users.Add(user);
            db.SaveChanges();

            MessageBox.Show("Регистрация прошла успешно");

            Close();
        }
    }
}