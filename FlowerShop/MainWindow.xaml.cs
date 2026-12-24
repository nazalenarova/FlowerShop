using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using FlowerShop.Models;

namespace FlowerShop
{
    /// <summary>
    /// Interaction logic for MainWindow.xaml
    /// </summary>
    public partial class MainWindow : Window
    {
        FlowerShopContext db = new FlowerShopContext();
        public MainWindow()
        {
            InitializeComponent();
        }
        private void LoginButton_Click(object sender, RoutedEventArgs e)
        {
            // Получение логина и пароля
            string login = LoginTextBox.Text;
            string password = PasswordBox.Password;

            // Проверка заполнения
            if (string.IsNullOrWhiteSpace(login) ||
                string.IsNullOrWhiteSpace(password))
            {
                MessageBox.Show("Заполните все поля");
                return;
            }

            // поиск пользователя в БД
            User? user = db.Users.FirstOrDefault(u =>
                u.Login == login && u.Password == password);

            // Проверка данных
            if (user == null)
            {
                MessageBox.Show("Неверный логин или пароль");
                return;
            }

            CatalogWindow window = new CatalogWindow(user);
            window.Show();

            Close();
        }

        private void RegistrationButton_Click(object sender, RoutedEventArgs e)
        {
            // Открываем окно регистрации
            RegistrationWindow window = new RegistrationWindow();
            window.ShowDialog();
        }

    }
}