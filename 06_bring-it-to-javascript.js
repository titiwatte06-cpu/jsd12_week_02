const Employee = {
  customerID: "001",
  name: "John Doe",
  age: 30,
  phoneNumber: "0917318306",
  lineid: "john_doe_line"
};

let Orders = {
  orderID: "Order002",
  customerID: "001",
  Product_ID: "PROD456",
    quantity: 2,
  Product_Name : "Olympus OM-D",
  Product_type : "Camera",
  Date : "2024-06-01",
  Status : "Processing",
  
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

let StorageLocations = {
  shelf_name: "Shelf A",
  box_name: "Box 1",
  description: "Contains camera accessories"
}

let Product = {
  Product_ID: "PROD456",
  Product_Name : "Olympus OM-D",
  Product_type : "Camera",
  price: 600,
  quantity: 10,
  storage_location: StorageLocations
}

let Orderitems = {
  orderID: "Order002",
  Product_ID: "PROD456",
  quantity: 2,
  price : 1200,
  subtotal : 2400
}

let FilmProcessing = {
  order_item_id: "OrderItem001",
  status: "In Progress",
  storage_location_id: "Storage001",
  estimated_completion_date: "2024-06-15"

}

let CameraRepairs = {
  order_item_id: "OrderItem002",
  camera_model: "Olympus OM-D",
  serial_number: "SN123456",
  problem_description: "Lens issue",
  status: "In Progress",
  storage_location_id: "Storage002",
  estimated_completion_date: "2024-06-20"
};

if (Product.price > 1000) {
  console.log("This product is expensive.");
  } 
    
  else {
    console.log("This product is affordable.");
  }


console.log(Employee);
console.log(Order);
console.log(Transaction);
console.log(StorageLocations);
console.log(Product);
console.log(Orderitems);
console.log(FilmProcessing);
console.log(CameraRepairs);