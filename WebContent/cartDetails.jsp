<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="com.shashi.service.impl.*, com.shashi.service.*,com.shashi.beans.*,
                 java.util.*,javax.servlet.ServletOutputStream,java.io.*,
                 com.shashi.discount.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Cart Details</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/changes.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
</head>
<body style="background-color: #E6F9E6;">

<%--
    SESSION CHECK
--%>
<%
    String userName = (String) session.getAttribute("username");
    String password = (String) session.getAttribute("password");

    if (userName == null || password == null) {
        response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
        return;
    }

    /* ---------- QUANTITY UPDATE / ADD / REMOVE ---------- */
    String addS = request.getParameter("add");
    if (addS != null) {
        int add = Integer.parseInt(addS);
        String uid = request.getParameter("uid");
        String pid = request.getParameter("pid");
        int avail = Integer.parseInt(request.getParameter("avail"));
        int cartQty = Integer.parseInt(request.getParameter("qty"));
        CartServiceImpl cart = new CartServiceImpl();

        if (add == 1) {                     // ADD
            if (cartQty + 1 <= avail) {
                cart.addProductToCart(uid, pid, 1);
            } else {
                response.sendRedirect("./AddtoCart?pid=" + pid + "&pqty=" + (cartQty + 1));
            }
        } else if (add == 0) {              // REMOVE
            cart.removeProductFromCart(uid, pid);
        }
    }

    /* ---------- PROMO CODE (applied once for the whole cart) ---------- */
    String promoCode = request.getParameter("promoCode");   // can be null
%>

<jsp:include page="header.jsp" />

<div class="text-center" style="color:green;font-size:24px;font-weight:bold;">Cart Items</div>

<div class="container">
    <table class="table table-hover">
        <thead style="background-color:#186188;color:white;font-size:16px;font-weight:bold;">
            <tr>
                <th>Picture</th><th>Products</th><th>Price</th><th>Quantity</th>
                <th>Add</th><th>Remove</th><th>Discount</th><th>Amount</th>
            </tr>
        </thead>
        <tbody style="background-color:white;font-size:15px;font-weight:bold;">

        <%
            CartServiceImpl cart = new CartServiceImpl();
            List<CartBean> cartItems = cart.getAllCartItems(userName);

            // ----- SOLID Discount Calculator -----
            DiscountCalculator discountCalc = new DiscountCalculator(
                    new QuantityDiscountStrategy(),
                    new PromoCodeDiscountStrategy(),
                    new ProductDiscountStrategy(),
                    new BuyTwoGetOneFreeStrategy()
            );

            double totAmount      = 0.0;
            double totalDiscount  = 0.0;

            for (CartBean item : cartItems) {
                String prodId   = item.getProdId();
                int    qty      = item.getQuantity();
                ProductBean product = new ProductServiceImpl().getProductDetails(prodId);

                double itemDiscount = discountCalc.calculateItemDiscount(product, qty, promoCode);
                double itemAmount   = product.getProdPrice() * qty - itemDiscount;

                totAmount     += itemAmount;
                totalDiscount += itemDiscount;

                if (qty > 0) {
        %>
                <tr>
                    <td><img src="./ShowImage?pid=<%=product.getProdId()%>" style="width:50px;height:50px;"></td>
                    <td><%=product.getProdName()%></td>
                    <td><%=product.getProdPrice()%></td>

                    <td>
                        <form method="post" action="./UpdateToCart">
                            <input type="number" name="pqty" value="<%=qty%>" style="max-width:70px;" min="0">
                            <input type="hidden" name="pid" value="<%=product.getProdId()%>">
                            <input type="submit" name="Update" value="Update" style="max-width:80px;">
                        </form>
                    </td>

                    <td><a href="cartDetails.jsp?add=1&uid=<%=userName%>&pid=<%=product.getProdId()%>&avail=<%=product.getProdQuantity()%>&qty=<%=qty%>"><i class="fa fa-plus"></i></a></td>
                    <td><a href="cartDetails.jsp?add=0&uid=<%=userName%>&pid=<%=product.getProdId()%>&avail=<%=product.getProdQuantity()%>&qty=<%=qty%>"><i class="fa fa-minus"></i></a></td>

                    <td>
                        <%=String.format("%.2f", itemDiscount)%>
                        <form method="post" action="cartDetails.jsp" style="margin-top:5px;">
                            <input type="text" name="promoCode" placeholder="Enter Promo Code" style="max-width:120px;">
                            <input type="submit" value="Apply" style="max-width:80px;">
                        </form>
                    </td>

                    <td><%=String.format("%.2f", itemAmount)%></td>
                </tr>
        <%
                }
            }
        %>

        <!-- TOTAL DISCOUNT ROW -->
        <tr style="background-color:grey;color:white;">
            <td colspan="6" style="text-align:center;">Total Discount (in Rupees)</td>
            <td><%=String.format("%.2f", totalDiscount)%></td>
            <td></td>
        </tr>

        <!-- TOTAL AMOUNT ROW -->
        <tr style="background-color:grey;color:white;">
            <td colspan="6" style="text-align:center;">Total Amount to Pay (in Rupees)</td>
            <td></td>
            <td><%=String.format("%.2f", totAmount)%></td>
        </tr>

        <% if (totAmount != 0) { %>
        <tr style="background-color:grey;color:white;">
            <td colspan="5"></td>
            <td>
                <form method="post"><button formaction="userHome.jsp" style="background-color:black;color:white;">Cancel</button></form>
            </td>
            <td colspan="2" align="center">
                <form method="post"><button style="background-color:blue;color:white;" formaction="payment.jsp?amount=<%=totAmount%>">Pay Now</button></form>
            </td>
        </tr>
        <% } %>

        </tbody>
    </table>
</div>

<%@ include file="footer.html"%>
</body>
</html>