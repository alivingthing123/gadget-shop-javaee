package entity;

import java.util.ArrayList;
import java.util.List;

//only for session
//not in db
public class Cart {

	private List <CartItem> items = new ArrayList<>();
	
	public Cart() {
		
	}

	public List<CartItem> getItems() {
		return items;
	} 
	//getter pl htoke htrr
	
	public void addItem (Product product , int quantity ){
		for (CartItem item : items) {
			if  ( item.getProduct().getId().equals(product.getId())){
				item.setQuantity(item.getQuantity()+quantity);
				return;
			}
		}
		items.add(new CartItem(product, quantity));
	}
	
	public void removeItem (Long productId) {
		items.removeIf(it->
			it.getProduct().getId().equals(productId)
		); // arrow function - short codes 
	}
	public double getTotal()
	  {
	    double total=0;
	    for (CartItem item:items)
	    {
	      total += item.getProduct().getPrice()*item.getQuantity();
	    }
	    return total;
	  }
	  
	  public void clear()
	  {
	    items.clear();
 }
	  public int getCount() {
		    
		    return items != null ? items.size() : 0;
		}
}


