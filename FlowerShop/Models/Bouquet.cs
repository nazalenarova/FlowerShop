using System;
using System.Collections.Generic;

namespace FlowerShop.Models;

public partial class Bouquet
{
    public int Id { get; set; }

    public string Name { get; set; } = null!;

    public string Img { get; set; } = null!;

    public decimal Price { get; set; }

    public virtual ICollection<Basket> Baskets { get; set; } = new List<Basket>();
}
