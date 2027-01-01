package entity;

import java.util.Date;

public class Order {
    private Long id;
    private User user; 
    private double total;
    private Date orderDate;
    private String status; 

    
    public Order() {
    }

   
    public Order(Long id, User user, double total, Date orderDate, String status) {
        this.id = id;
        this.user = user;
        this.total = total;
        this.orderDate = orderDate;
        this.status = status;
    }

   
    public Order(User user, double total, Date orderDate, String status) {
        this.user = user;
        this.total = total;
        this.orderDate = orderDate;
        this.status = status;
    }

    
    public Order(User user, double total, Date orderDate) {
        this.user = user;
        this.total = total;
        this.orderDate = orderDate;
        this.status = "Pending"; 
    }

    

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public double getTotal() {
        return total;
    }

    public void setTotal(double total) {
        this.total = total;
    }

    public Date getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Date orderDate) {
        this.orderDate = orderDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}