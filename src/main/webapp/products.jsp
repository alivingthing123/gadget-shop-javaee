<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.Map" %>
<%@ page import="dao.ProductImageDAO" %>
<%@ page import="entity.ProductImage" %>

<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

<%
    ProductImageDAO imgDAO = new ProductImageDAO();
    Map<Long,String> productImages = new java.util.HashMap<>();
    if(request.getAttribute("products") != null){
        List products = (List) request.getAttribute("products");
        for(Object obj : products){
            entity.Product p = (entity.Product) obj;
            ProductImage pi = imgDAO.findByProductId(p.getId()).orElse(null);
            if(pi != null){
                productImages.put(p.getId(), pi.getImagePath());
            }
        }
    }
    request.setAttribute("productImages", productImages);
%>

<c:set var="imagePath" value="admin/uploads/products" />

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold">Product Management</h2>
        
        <button class="btn btn-success rounded-pill shadow-sm" data-bs-toggle="modal" data-bs-target="#addProductModal">
            <i class="bi bi-plus-lg"></i> Add Product
        </button>
    </div>

    <div class="card shadow-sm border-0 rounded-3">
        <div class="card-body p-0">
            <table class="table table-hover align-middle mb-0 text-center">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Price</th>
                        <th>Stock</th>
                        <th>Barcode</th>
                        <th>Image</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="product" items="${products}">
                        <tr>
                            <td>${product.id}</td>
                            <td class="fw-bold">${product.name}</td>
                            
                            <td>$ ${product.price}</td>
                            <td>
                                <span class="badge rounded-pill ${product.stock > 10 ? 'bg-success' : 'bg-warning text-dark'}">
                                    ${product.stock}
                                </span>
                            </td>
                            <td>${product.barcode}</td>
                            <td>
                                <img src="${pageContext.request.contextPath}/${productImages[product.id] != null ? productImages[product.id] : imagePath.concat('/default.png')}" 
                                     class="rounded border shadow-sm" width="50" height="50" style="object-fit: cover;">
                            </td>
                            <td>
                                <div class="btn-group border rounded shadow-sm">
                                <!-- Edit Button -->
                                    <button class="btn btn-sm editProductBtn" 
                                        data-id="${product.id}" 
                                        data-name="${product.name}" 
                                        data-price="${product.price}" 
                                        data-stock="${product.stock}" 
                                        data-barcode="${product.barcode}" 
                                        data-category="${product.category}"
                                        data-bs-toggle="modal" data-bs-target="#editProductModal">
                                        <i class="bi bi-pencil-square text-warning"></i>
                                    </button>
                                   <!-- View Button -->
                                    <button class="btn btn-sm viewProductBtn" 
                                        data-id="${product.id}" data-name="${product.name}" data-price="${product.price}" 
                                        data-stock="${product.stock}" data-barcode="${product.barcode}" 
                                        data-bs-toggle="modal" data-bs-target="#viewProductModal">
                                        <i class="bi bi-eye text-primary"></i>
                                    </button>
                                    <button class="btn btn-sm uploadImageBtn" 
                                        data-id="${product.id}" 
                                        data-bs-toggle="modal" data-bs-target="#uploadImageModal">
                                        <i class="bi bi-camera text-info"></i>
                                    </button>
                                    <!-- del Button -->
										<a href="dashboard?mode=DELETEP&id=${product.id}" 
										   class="btn btn-sm" 
										   onclick="return confirm('Are u sure to delete this product');">
										    <i class="bi bi-trash text-danger"></i>
										</a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<div class="modal fade" id="addProductModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content border-0 shadow">
            <div class="modal-header bg-success text-white">
                <h5 class="modal-title"><i class="bi bi-plus-circle me-2"></i>Add New Product</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <form action="dashboard" method="post">
                <div class="modal-body text-start">
                    <input type="hidden" name="mode" value="ADDP">
                    <div class="mb-3">
                        <label class="form-label fw-bold">Product Name</label>
                        <input type="text" class="form-control" name="name" placeholder="Enter product name" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Price ($)</label>
                        <input type="number" step="0.01" class="form-control" name="price" placeholder="0.00" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Stock Quantity</label>
                        <input type="number" class="form-control" name="stock" placeholder="Enter stock amount" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Barcode</label>
                        <input type="text" class="form-control" name="barcode" placeholder="Scan or type barcode">
                    </div>
                    
                    <div class="mb-3">
					    <label class="form-label fw-bold">Category</label>
					    <select class="form-select" name="category" required>
					        <option value="protector">Protector</option>
					        <option value="case">Case</option>
					        <option value="sticker">Sticker</option>
					        <option value="Power">Cable & Charger</option>
					        <option value="powerbank">Powerbank</option>
					        <option value="accessory">Accessory</option>
					    </select>
					</div>
                </div>
                <div class="modal-footer bg-light">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-success px-4">Save Product</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="editProductModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header"><h5>Edit Product</h5><button type="button" class="btn-close" data-bs-dismiss="modal"></button></div>
            <form action="dashboard" method="post">
                <div class="modal-body text-start">
                    <input type="hidden" name="mode" value="EDITP">
                    <input type="hidden" name="id" id="editProductId">
                    <div class="mb-2"><label>Name</label><input type="text" class="form-control" name="name" id="editProductName"></div>
                    <div class="mb-2"><label>Price</label><input type="number" step="0.01" class="form-control" name="price" id="editProductPrice"></div>
                    <div class="mb-2"><label>Stock</label><input type="number" class="form-control" name="stock" id="editProductStock"></div>
                    <div class="mb-2"><label>Barcode</label><input type="text" class="form-control" name="barcode" id="editProductBarcode"></div>
                    <div class="mb-2">
					    <label class="form-label fw-bold">Category</label>
					    <select class="form-select" name="category" id="editProductCategory" required>
					        <option value="protector">Protector</option>
					        <option value="case">Case</option>
					        <option value="sticker">Sticker</option>
					        <option value="Power">Cable & Charger</option> 
					        <option value="powerbank">Powerbank</option>
					        <option value="accessory">Accessory</option>
					    </select>
					</div>
                </div>
                <div class="modal-footer"><button type="submit" class="btn btn-success">Update</button></div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="viewProductModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header"><h5>Product Detail</h5><button type="button" class="btn-close" data-bs-dismiss="modal"></button></div>
            <div class="modal-body text-start">
                <div class="mb-2"><label>ID</label><input type="text" class="form-control" id="viewProductId" readonly></div>
                <div class="mb-2"><label>Name</label><input type="text" class="form-control" id="viewProductName" readonly></div>
                <div class="mb-2"><label>Price</label><input type="text" class="form-control" id="viewProductPrice" readonly></div>
                <div class="mb-2"><label>Stock</label><input type="text" class="form-control" id="viewProductStock" readonly></div>
                <div class="mb-2"><label>Barcode</label><input type="text" class="form-control" id="viewProductBarcode" readonly></div>
                
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="uploadImageModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header"><h5>Upload Image</h5><button type="button" class="btn-close" data-bs-dismiss="modal"></button></div>
            <form action="${pageContext.request.contextPath}/product-image" method="post" enctype="multipart/form-data">
                <div class="modal-body">
                    <input type="hidden" name="productId" id="uploadProductId">
                    <input type="file" name="image" class="form-control" required>
                </div>
                <div class="modal-footer"><button type="submit" class="btn btn-primary">Upload</button></div>
            </form>
        </div>
    </div>
</div>

<script>
document.addEventListener("DOMContentLoaded", function() {
    // Edit Action
    document.querySelectorAll(".editProductBtn").forEach(btn => {
        btn.addEventListener("click", function() {
            document.getElementById("editProductId").value = this.dataset.id;
            document.getElementById("editProductName").value = this.dataset.name;
            document.getElementById("editProductPrice").value = this.dataset.price;
            document.getElementById("editProductStock").value = this.dataset.stock;
            document.getElementById("editProductBarcode").value = this.dataset.barcode;
            document.getElementById("editProductCategory").value = this.dataset.category;
            
        });
    });

    // View Action 
    document.querySelectorAll(".viewProductBtn").forEach(btn => {
        btn.addEventListener("click", function() {
            document.getElementById("viewProductId").value = this.dataset.id;
            document.getElementById("viewProductName").value = this.dataset.name;
            document.getElementById("viewProductPrice").value = this.dataset.price;
            document.getElementById("viewProductStock").value = this.dataset.stock;
            document.getElementById("viewProductBarcode").value = this.dataset.barcode;
            document.getElementById("viewProductCategory").value = this.dataset.category;
        });
    });

    // Upload Action
    document.querySelectorAll(".uploadImageBtn").forEach(btn => {
        btn.addEventListener("click", function() {
            document.getElementById("uploadProductId").value = this.dataset.id;
        });
    });
});
</script>