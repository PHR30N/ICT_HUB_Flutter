import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:session4/presentaion/cubit/home_cubit.dart';
import 'package:session4/presentaion/cubit/home_state.dart';

class ProductsDetailsPage extends StatefulWidget {
  const ProductsDetailsPage({super.key, required this.id});
  final String id ;
  @override
  State<ProductsDetailsPage> createState() => _ProductsDetailsPageState();
}

class _ProductsDetailsPageState extends State<ProductsDetailsPage> {
  int counter = 1;
  void increment(){setState(() {
    counter++;
  });}
  void decrement(){setState((){counter--;});}
  @override
  initState() {
    super.initState();
    context.read<HomeCubit>().getProductById(id: widget.id);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return switch(state){
            GetProductByIdLoadingState() => const Center(child: CircularProgressIndicator()),
            GetProductByIdFailureState(:final message, ) => Center(child: Text(message)),
            GetProductByIdSuccessState(: final product,)=>
            Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        product.coverPictureUrl,
                        width: double.infinity,
                        height: 300,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text("Name: ${product.name}",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.yellowAccent,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Price: \$${product.price}",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Description",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: const Text('Add to Cart'),
                      ),
                    ),
                    SizedBox(
                      height: 200,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 40,
                            height: 20,
                            decoration: BoxDecoration(color: Colors.blue[500],
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withOpacity(0.3),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],),
                            
                          
                          child: Center(child: Text(counter.toString(),style: TextStyle(color: Colors.white),)),
                          ),
                          IconButton(
                            onPressed: () =>increment(),
                            icon: const Icon(Icons.add),
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(Colors.green[100]),
                            ),
                            color: Colors.green,
                          ),
                        IconButton(
                            onPressed: () =>decrement(),
                            icon: const Icon(Icons.remove),
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(Colors.red[100]),
                            ),
                            color: Colors.red,
                          ),
                        
                        ],
                      ),
                    ),
                  ],
                ),
              ),
             _=> const SizedBox.shrink(),
          };
          },
          ),
    );
  }
}