package entity;

public class Product {
	private Long id;
	private String name;
	private double price;
	private String category;
	private int stock;
	private String barcode;
	private String imageUrl;
	
	public Product() {
		// TODO Auto-generated constructor stub
	}
	
	public Product(Long id, String name, double price, String category, int stock, String barcode, String imageUrl) {
		super();
		this.id = id;
		this.name = name;
		this.price = price;
		this.category = category;
		this.stock = stock;
		this.barcode = barcode;
		this.imageUrl = imageUrl;
	}
	
	public Product(String name, double price, String category, int stock, String barcode, String imageUrl) {
		super();
		this.name = name;
		this.price = price;
		this.category = category;
		this.stock = stock;
		this.barcode = barcode;
		this.imageUrl = imageUrl;
	}
	
	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	public Product(Long id, String name, double price, int stock, String barcode,String imageUrl) {
		
		this.id = id;
		this.name = name;
		this.price = price;
		this.stock = stock;
		this.barcode = barcode;
		this.imageUrl = imageUrl;
	}
	public Product(String name, double price, int stock, String barcode,String imageUrl) {
		
		this.name = name;
		this.price = price;
		this.stock = stock;
		this.barcode = barcode;
		this.imageUrl = imageUrl;
	}
	public Product(String name, double price, int stock, String barcode) {
        this.name = name;
        this.price = price;
        this.stock = stock;
        this.barcode = barcode;
        this.imageUrl = "default.png"; // ပုံမပါလာရင် default ပုံပဲ သတ်မှတ်
    }
	public Long getId() {
		return id;
	}
	public void setId(Long id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public double getPrice() {
		return price;
	}
	public void setPrice(double price) {
		this.price = price;
	}
	public int getStock() {
		return stock;
	}
	public void setStock(int stock) {
		this.stock = stock;
	}
	public String getBarcode() {
		return barcode;
	}
	public void setBarcode(String barcode) {
		this.barcode = barcode;
	}

	public String getImageUrl() {
		return imageUrl;
	}

	public void setImageUrl(String imageUrl) {
		this.imageUrl = imageUrl;
	}
	
	
}
