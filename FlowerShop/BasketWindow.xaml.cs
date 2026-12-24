using FlowerShop.Models;
using System.Linq;
using System.Windows;
using System.Windows.Controls;

namespace FlowerShop
{
    public partial class BasketWindow : Window
    {
        FlowerShopContext db = new FlowerShopContext();

        User currentUser;

        Order? order;

        public BasketWindow(User user)
        {
            InitializeComponent();

            // Запоминаем авторизованного пользователя
            currentUser = user;

            // Загрузка корзины
            LoadBasket();
        }

        private void LoadBasket()
        {
            // Поиск неоформленного заказа
            order = db.Orders.FirstOrDefault(o =>
                o.UserId == currentUser.Id && o.IsCompleted == false);

            // Проверка наличия заказа
            if (order == null)
            {
                BasketListBox.ItemsSource = null;
                TotalTextBlock.Text = "Итого: 0 руб.";
                return;
            }

            // Получение товаров из корзины
            var baskets = db.Baskets
                .Where(b => b.OrderId == order.Id)
                .Select(b => new
                {
                    b.Id,
                    b.Bouquet.Name,
                    b.Bouquet.Price,
                    b.Quantity,
                    Sum = b.Bouquet.Price * b.Quantity,
                    Photo = "pack://application:,,,/Images/" + b.Bouquet.Img
                }).ToList();

            // Вывод товаров в корзину
            BasketListBox.ItemsSource = baskets;

            // Вывод итоговой стоимости
            TotalTextBlock.Text = "Итого: " + order.Cost + " руб.";
        }

        // Удаление букета из корзины
        private void DeleteButton_Click(object sender, RoutedEventArgs e)
        {
            // Проверка выбора букета
            if (BasketListBox.SelectedItem == null || order == null)
            {
                MessageBox.Show("Выберите букет");
                return;
            }

            // Получение номера записи
            int id = (int)BasketListBox.SelectedValue;

            // Поиск записи в корзине
            Basket basket = db.Baskets.First(b => b.Id == id);

            // Поиск букета
            Bouquet bouquet = db.Bouquets.First(b =>
                b.Id == basket.BouquetId);

            // Уменьшение количества
            if (basket.Quantity > 1)
            {
                basket.Quantity--;
            }
            else
            {
                // Удаление записи из корзины
                db.Baskets.Remove(basket);
            }

            // Пересчет итоговой стоимости
            order.Cost -= bouquet.Price;

            // Сохранение изменений в БД
            db.SaveChanges();

            // Обновление корзины
            LoadBasket();
        }

        // Возвращение в каталог
        private void BackButton_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }

        //оформление заказа
        private void OrderButton_Click(object sender, RoutedEventArgs e)
        {
            // Проверка наличия товаров в корзине
            if (order == null || BasketListBox.Items.Count == 0)
            {
                MessageBox.Show("Корзина пуста");
                return;
            }

            // Открытие окна оформления заказа
            OrderWindow window = new OrderWindow(currentUser, order);

            if (window.ShowDialog() == true)
            {
                // Сохранение изменений в БД
                db.SaveChanges();

                MessageBox.Show("Заказ успешно оформлен");

                // Обновление корзины
                LoadBasket();
            }
        }
    }
}