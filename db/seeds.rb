# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

womens_shoes = Group.find_or_create_by!(name: "Women's Shoes")

products = [
  {
    name: "Classic Leather Pump",
    description: "Timeless stiletto pump crafted from genuine leather with a 3.5-inch heel. Features a cushioned insole for all-day comfort. Available in black and nude.",
    price: 129.99,
    image_url: "https://picsum.photos/seed/pump-classic/600/400"
  },
  {
    name: "Strappy Block Heel Sandal",
    description: "Chic block-heel sandal with adjustable ankle strap and criss-cross front straps. 2.5-inch heel. Perfect for evening outings or casual brunch.",
    price: 89.99,
    image_url: "https://picsum.photos/seed/block-heel-sandal/600/400"
  },
  {
    name: "Suede Chelsea Boot",
    description: "Sleek pull-on Chelsea boot in premium suede with elastic side panels and a stacked 1.5-inch heel. Pairs effortlessly with jeans or midi skirts.",
    price: 174.99,
    image_url: "https://picsum.photos/seed/chelsea-boot-suede/600/400"
  },
  {
    name: "White Leather Sneaker",
    description: "Minimalist low-top sneaker in full-grain white leather with a lightly padded collar and flexible rubber sole. A wardrobe essential.",
    price: 95.00,
    image_url: "https://picsum.photos/seed/white-sneaker-leather/600/400"
  },
  {
    name: "Espadrille Wedge Sandal",
    description: "Summer-ready wedge sandal with a braided jute platform (2-inch) and canvas upper with tie-around ankle lace. Lightweight and breathable.",
    price: 64.99,
    image_url: "https://picsum.photos/seed/espadrille-wedge/600/400"
  },
  {
    name: "Pointed-Toe Ballet Flat",
    description: "Elegant pointed-toe flat in soft lambskin with a barely-there heel and tonal stitching. Available in six colors including blush, black, and camel.",
    price: 79.99,
    image_url: "https://picsum.photos/seed/ballet-flat-pointed/600/400"
  },
  {
    name: "Over-the-Knee Stretch Boot",
    description: "Dramatic OTK boot in stretchy faux suede that hugs the leg beautifully. Features a hidden side zip and a 1-inch stacked heel.",
    price: 149.99,
    image_url: "https://picsum.photos/seed/otk-stretch-boot/600/400"
  },
  {
    name: "Slip-On Loafer",
    description: "Classic horsebit loafer in polished calfskin leather. Gold-tone hardware, leather lining, and a low stacked heel. Office-ready and weekend-perfect.",
    price: 119.99,
    image_url: "https://picsum.photos/seed/loafer-slip-on/600/400"
  },
  {
    name: "Platform Oxford",
    description: "Chunky platform oxford with a 2-inch lug sole and lace-up front. Made from vegan leather in a range of bold colors including white, black, and cherry red.",
    price: 109.99,
    image_url: "https://picsum.photos/seed/platform-oxford/600/400"
  },
  {
    name: "Kitten Heel Mule",
    description: "Sophisticated backless mule with a 1.5-inch kitten heel and square toe. Crafted from satin-finish fabric, ideal for cocktail events.",
    price: 99.99,
    image_url: "https://picsum.photos/seed/kitten-heel-mule/600/400"
  },
  {
    name: "Running Sneaker",
    description: "High-performance running sneaker with responsive foam midsole, breathable mesh upper, and reflective details. Engineered for road running and everyday wear.",
    price: 134.99,
    image_url: "https://picsum.photos/seed/running-sneaker-women/600/400"
  },
  {
    name: "Ankle Strap Heeled Sandal",
    description: "Elegant heeled sandal featuring a thin toe strap and adjustable ankle band. 3-inch stiletto heel. Perfect for weddings and formal events.",
    price: 115.00,
    image_url: "https://picsum.photos/seed/ankle-strap-heel/600/400"
  },
  {
    name: "Lug Sole Ankle Boot",
    description: "Edgy ankle boot with chunky lug sole, side zip closure, and a padded collar. Made from faux leather with a matte finish.",
    price: 139.99,
    image_url: "https://picsum.photos/seed/lug-ankle-boot/600/400"
  },
  {
    name: "Slip-On Mule Sneaker",
    description: "Casual mule sneaker with a backless design, canvas upper, and vulcanized rubber sole. Easy on-off style for errands and weekend adventures.",
    price: 59.99,
    image_url: "https://picsum.photos/seed/mule-sneaker-canvas/600/400"
  },
  {
    name: "Knee-High Leather Boot",
    description: "Polished knee-high boot in smooth full-grain leather with a side zip and a 1.5-inch block heel. Pairs beautifully with dresses and tailored trousers.",
    price: 229.99,
    image_url: "https://picsum.photos/seed/knee-high-leather/600/400"
  },
  {
    name: "Cork Wedge Clog",
    description: "Retro-inspired clog with a natural cork wedge (2.5 inches), adjustable buckle strap, and contoured footbed with arch support.",
    price: 74.99,
    image_url: "https://picsum.photos/seed/cork-wedge-clog/600/400"
  },
  {
    name: "Metallic Strappy Sandal",
    description: "Show-stopping metallic sandal with multi-strap upper and a 4-inch heel. Available in gold and silver. Designed for nights out and special occasions.",
    price: 104.99,
    image_url: "https://picsum.photos/seed/metallic-strappy-sandal/600/400"
  },
  {
    name: "Comfort Walking Flat",
    description: "Orthopedic-friendly flat with memory foam insole, wide toe box, and slip-resistant outsole. Designed for all-day wear without compromising style.",
    price: 69.99,
    image_url: "https://picsum.photos/seed/comfort-walking-flat/600/400"
  },
  {
    name: "Suede Ankle Boot with Fringe",
    description: "Bohemian ankle boot in soft suede with playful fringe detailing along the shaft and a stacked 2-inch heel. Western-inspired chic.",
    price: 154.99,
    image_url: "https://picsum.photos/seed/fringe-ankle-boot/600/400"
  },
  {
    name: "Canvas High-Top Sneaker",
    description: "Retro high-top sneaker in durable canvas with a vulcanized rubber sole and metal eyelet lacing. A street-style staple in multiple colorways.",
    price: 55.00,
    image_url: "https://picsum.photos/seed/canvas-hightop/600/400"
  },
  {
    name: "Pointed Toe Kitten Heel",
    description: "Refined pointed-toe pump with a 1.75-inch kitten heel. Crafted from patent leather for a polished finish. A versatile work-to-evening shoe.",
    price: 124.99,
    image_url: "https://picsum.photos/seed/kitten-heel-patent/600/400"
  },
  {
    name: "Fisherman Sandal",
    description: "Woven fisherman sandal with adjustable hook-and-loop closure and a cushioned cork footbed. Combines artisan craftsmanship with everyday comfort.",
    price: 79.00,
    image_url: "https://picsum.photos/seed/fisherman-sandal/600/400"
  },
  {
    name: "Velvet Block Heel Pump",
    description: "Luxurious velvet pump with a square toe and sturdy 3-inch block heel. Rich jewel-tone colors including emerald, burgundy, and sapphire.",
    price: 139.00,
    image_url: "https://picsum.photos/seed/velvet-block-pump/600/400"
  },
  {
    name: "Sporty Slide Sandal",
    description: "Adjustable two-band slide sandal with a cushioned EVA footbed and textured outsole. Lightweight and water-resistant for pool, beach, or casual wear.",
    price: 44.99,
    image_url: "https://picsum.photos/seed/sporty-slide-sandal/600/400"
  },
  {
    name: "Bow-Detail Ballet Flat",
    description: "Whimsical ballet flat adorned with a grosgrain ribbon bow at the toe. Soft leather lining and flexible sole for a barely-there fit.",
    price: 84.99,
    image_url: "https://picsum.photos/seed/bow-ballet-flat/600/400"
  },
  {
    name: "Mesh Lace-Up Sneaker",
    description: "Lightweight lace-up sneaker with engineered mesh upper, knit sock collar, and responsive cushioning. Ideal for gym sessions and everyday wear.",
    price: 89.00,
    image_url: "https://picsum.photos/seed/mesh-laceup-sneaker/600/400"
  },
  {
    name: "Western Cowboy Boot",
    description: "Authentic Western boot in full-grain leather with intricate stitching, pull-on loops, and a classic stacked heel. A statement piece for any wardrobe.",
    price: 264.99,
    image_url: "https://picsum.photos/seed/western-cowboy-boot/600/400"
  },
  {
    name: "Transparent Strap Heel",
    description: "Trendy barely-there heel with PVC transparent straps and a nude effect. 3.5-inch heel with a delicate ankle strap. Great for showing off a pedicure.",
    price: 95.99,
    image_url: "https://picsum.photos/seed/transparent-strap-heel/600/400"
  },
  {
    name: "Embellished Flat Sandal",
    description: "Resort-ready flat sandal with hand-applied bead and gem embellishments across the toe strap and ankle band. Pairs beautifully with summer dresses.",
    price: 72.00,
    image_url: "https://picsum.photos/seed/embellished-flat-sandal/600/400"
  },
  {
    name: "Chelsea Rain Boot",
    description: "Waterproof Chelsea-style rain boot in glossy natural rubber with elastic side gussets and a cushioned insole. Stylish protection for rainy days.",
    price: 98.00,
    image_url: "https://picsum.photos/seed/chelsea-rain-boot/600/400"
  }
]

products.each do |attrs|
  p = Product.find_or_initialize_by(name: attrs[:name], group: womens_shoes)
  p.description = attrs[:description]
  p.price       = attrs[:price]
  p.image_url   = attrs[:image_url]
  p.save!
end

puts "Seeded #{Product.where(group: womens_shoes).count} women's shoe products."
