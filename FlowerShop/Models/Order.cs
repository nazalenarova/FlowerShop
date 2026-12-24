using System;
using System.Collections.Generic;

namespace FlowerShop.Models;

public partial class Order
{
    public int Id { get; set; }

    public int UserId { get; set; }

    public DateTime? DeliveryTime { get; set; }

    public string? DeliveryAddress { get; set; }

    public decimal? Cost { get; set; }

    public string? Name { get; set; }

    public string? Phone { get; set; }

    public bool IsCompleted { get; set; }

    public virtual ICollection<Basket> Baskets { get; set; } = new List<Basket>();

    public virtual User User { get; set; } = null!;
}
