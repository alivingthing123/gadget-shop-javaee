package entity;

/*
 * 
 * 
 * 
 * 
 * CREATE TABLE product_image (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    product_id BIGINT UNIQUE,
    image_path VARCHAR(255),
    FOREIGN KEY (product_id) REFERENCES product(id)
);
*/


public class ProductImage {

    private Long id;
    private Long productId; //product obj
    private String imagePath;

    // No argument constructor
    public ProductImage() {}

    // All arguments
    public ProductImage(Long id, Long productId, String imagePath) {
        this.id = id;
        this.productId = productId;
        this.imagePath = imagePath;
    }

    // Without id
    public ProductImage(Long productId, String imagePath) {
        this.productId = productId;
        this.imagePath = imagePath;
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getProductId() {
        return productId;
    }

    public void setProductId(Long productId) {
        this.productId = productId;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }
}