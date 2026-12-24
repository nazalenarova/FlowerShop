using System;
using System.Collections.Generic;

namespace FlowerShop.Models;

public partial class Basket
{
    public int Id { get; set; }

    public int OrderId { get; set; }

    public int BouquetId { get; set; }

    public int Quantity { get; set; }

    public virtual Bouquet Bouquet { get; set; } = null!;

    public virtual Order Order { get; set; } = null!;
}
