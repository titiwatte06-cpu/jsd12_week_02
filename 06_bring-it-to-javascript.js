const Customer = {
  name: "John Doe",
  age: 30,
  phoneNumber: "0917318306",
  lineid: "john_doe_line",
  customerID: "001"
};

let Order = {
  orderID: "Order002",
  Product_ID: "PROD456",
    quantity: 2,
  Product_Name : "Olympus OM-D",
  Product_type : "Camera",
  Date : "2024-06-01",
  Status : "Processing",
  customerID: "001"
};

let Transaction = {
  Product_ID: "PROD456",
  CustomerID: "001",
  transaction_ID : "TXN789",
  transaction_amount: 1200,
  transaction_date: "2024-06-01",
  transaction_status: "Completed",
  paymentMethod : "QR Code",
};

console.log(Customer);
console.log(Order);
console.log(Transaction);