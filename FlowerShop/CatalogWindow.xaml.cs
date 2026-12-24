using FlowerShop.Models;
using System.Linq;
using System.Windows;
using System.Windows.Input;

namespace FlowerShop
{
    public partial class CatalogWindow : Window
    {
        FlowerShopContext db = new FlowerShopContext();

        User currentUser;

        public CatalogWindow(User user)
        {
            InitializeComponent();

            // Запоминаем авторизованного пользователя
            currentUser = user;

            // Загрузка букетов
            LoadBouquets();
        }

        private void LoadBouquets()
        {
            // Получение букетов из БД
            var bouquets = db.Bouquets.OrderBy(b => b.Id).ToList();

            // Вывод букетов в каталог
            BouquetListBox.ItemsSource = bouquets.Select(b => new
            {
                b.Id,
                b.Name,
                b.Price,
                Photo = "pack://application:,,,/Images/" + b.Img
            }).ToList();
        }

        // Добавление букета в корзину
        private void BouquetListBox_MouseDoubleClick(object sender,
            MouseButtonEventArgs e)
        {
            if (BouquetListBox.SelectedItem == null ||
                e.ChangedButton != MouseButton.Left)
            {
                return;
            }

            // Получаем номер выбранного букета
            int id = (int)BouquetListBox.SelectedValue;

            // Ищем корзину пользователя
            Order? order = db.Orders.FirstOrDefault(o =>
                o.UserId == currentUser.Id && o.IsCompleted == false);

            // Создаем корзину, если ее нет
            if (order == null)
            {
                order = new Order();

                order.UserId = currentUser.Id;
                order.IsCompleted = false;
                order.Cost = 0;

                db.Orders.Add(order);
                db.SaveChanges();
            }

            // Ищем букет в корзине
            Basket? basket = db.Baskets.FirstOrDefault(b =>
                b.OrderId == order.Id && b.BouquetId == id);

            if (basket == null)
            {
                // Добавляем новый букет
                basket = new Basket();

                basket.OrderId = order.Id;
                basket.BouquetId = id;
                basket.Quantity = 1;

                db.Baskets.Add(basket);
            }
            else
            {
                // Увеличиваем количество
                basket.Quantity++;
            }

            // Увеличиваем стоимость заказа
            Bouquet bouquet = db.Bouquets.First(b => b.Id == id);

            order.Cost += bouquet.Price;

            // Сохраняем изменения в БД
            db.SaveChanges();

            MessageBox.Show("Букет добавлен в корзину");
        }

        // Переход в корзину
        private void BasketButton_Click(object sender, RoutedEventArgs e)
        {
            BasketWindow window = new BasketWindow(currentUser);
            window.ShowDialog();

            // Обновляем данные после закрытия корзины
            db.ChangeTracker.Clear();
        }
    }
}