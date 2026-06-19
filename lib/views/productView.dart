import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ufs_machinetest/controller/productController.dart';

class Productview extends StatelessWidget {
  const Productview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product List"),
        centerTitle: true,
      ),


      body: Column(
        children: [

          TextField(decoration: InputDecoration(
            hintText: "search products",
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10)
            ),
          ),
            onChanged: (value){
            context.read<ProductController>().searchProduct(value);
            },

          ),

          SizedBox(height: 10,),


          Expanded(
            child: Consumer<ProductController>(builder: (BuildContext context, ProductController value, Widget? child) {
              if(value.isLoading){
                return Center(child: CircularProgressIndicator.adaptive(),);
              }

              if(value.error.isNotEmpty){
                return Center(child: ElevatedButton(onPressed: (){
                  value.fetchData();
                }, child: Text("Retry")),);
              }

              if(value.productList==null||value.productList!.isEmpty){
                return Center(child: Text("No Data"),);
              }



              return ListView.builder(
                itemCount: value.filterList.length,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {

                  return ListTile(
                    leading: CircleAvatar(backgroundImage: NetworkImage("${value.filterList[index].image}"),),
                    title: Text("${value.filterList[index].title}"),
                    trailing: Text("\$ ${value.filterList[index].price}"),
                  );

              },);


            },),
          ),
        ],
      ),

    );
  }
}
