class ApiConstants {
  static const String baseUrl = "https://deliverypersonnew.medrpha.com/api";

  //login APIs
  static const String admins = "$baseUrl/AccountApi/admins";
  static const String login = "$baseUrl/AccountApi/login";

 //Profile APIs
  static final String profile = "$baseUrl/AccountApi/GetDeliveryPersonById/1";

 //Orders APIs
 // 1. Delivered Orders List
  static String deliveredOrder(int dpId) {
    return "$baseUrl/OrderApi/delivered-orders/$dpId";
  }

  // 2. Received Orders List
  static String getDeliveredOrders(int dpersonid) {
    return "$baseUrl/OrderApi/getdeliveredorders/$dpersonid";
  }

  // 3. Order Details
  static String orderDetails(String orderId) {
    return "$baseUrl/OrderApi/GetOrderDetails/$orderId";
  }





}