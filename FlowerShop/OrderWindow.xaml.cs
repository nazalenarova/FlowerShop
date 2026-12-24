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
    public partial class OrderWindow : Window
    {
        Order currentOrder;

        public OrderWindow(User user, Order order)
        {
            InitializeComponent();

            // Запоминаем текущий заказ
            currentOrder = order;

            // Заполнение ФИО
            NameTextBox.Text = user.Name;

            // Заполнение телефона
            PhoneTextBox.Text = user.Phone.Replace("+7 ", "")
                .Replace(" ", "").Replace("-", "");

            // Разделение адреса
            string[] address = user.Address.Split(", ");

            // Заполнение улицы и дома
            StreetTextBox.Text = address[0].Replace("ул. ", "");
            HouseTextBox.Text = address[1].Replace("д. ", "");

            // Проверка наличия квартиры
            if (address.Length == 3)
            {
                ApartmentTextBox.Text = address[2].Replace("кв. ", "");
            }
            else
            {
                NoApartmentCheckBox.IsChecked = true;
                ApartmentTextBox.IsEnabled = false;
            }

            // Вывод итоговой стоимости
            TotalTextBlock.Text = "Итого: " + order.Cost + " руб.";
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

        // Подтверждение заказа
        private void ConfirmButton_Click(object sender,
            RoutedEventArgs e)
        {
            // Получение данных из полей
            string name = NameTextBox.Text.Trim();
            string phone = PhoneTextBox.Text;
            string street = StreetTextBox.Text.Trim();
            string house = HouseTextBox.Text.Trim();
            string apartment = ApartmentTextBox.Text.Trim();

            // Проверка заполнения
            if (name == "" || phone == "" ||
                street == "" || house == "")
            {
                MessageBox.Show("Заполните все обязательные поля");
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

            // Заполнение данных заказа
            currentOrder.Name = name;
            currentOrder.Phone = phone;
            currentOrder.DeliveryAddress = address;
            currentOrder.IsCompleted = true;

            // Подтверждение оформления заказа
            DialogResult = true;
        }
    }
}