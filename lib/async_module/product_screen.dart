
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_7/async_module/product_detail_screen.dart';
import'package:skeletonizer/skeletonizer.dart';
import 'product_model.dart';
import 'product_service.dart';
import 'dark_logic.dart';
import 'gridstyle_logic.dart';
import 'package:provider/provider.dart';




class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final _scroller = ScrollController();
  bool _showIcon = false;
  bool _isGridStyle = true;
  bool _dark = false;

  @override
  void initState() {
    super.initState();
    _scroller.addListener(() {
      if (_scroller.offset > 500) {
        setState(() {
          _showIcon = true;
        });
      } else {
        setState(() {
          _showIcon = false;
        });
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    _dark = context.watch<DarkLogic>().dark;
    _isGridStyle = context.watch<GridStyleLogic>().isGridStyle;
    
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Screen"),
    // actions: [
    //   IconButton(onPressed: () {
    //     context.read<DarkLogic>().toggleDark();
    //   }, icon: Icon(_dark ? Icons.light_mode : Icons.dark_mode)),
    //   IconButton(onPressed: () {
    //     context.read<GridStyleLogic>().toggleStyle();},
    //     icon: Icon(_isGridStyle ? Icons.list : Icons.grid_view),
    //     ),
    //   ],
    ),
    body: _buildBody(),);

  }
  Widget _buildFloating(){
    return FloatingActionButton(
      shape: CircleBorder(),
      onPressed: () {
        _scroller.animateTo(
          0.0, duration: Duration(milliseconds: 500), 
          curve: Curves.easeInOut);
      },
    );
  }
  
  final _service = Product();
  late Future<List<ProductModel>> _futureData = _service.readApi();
  
  Widget _buildBody(){
    return Center(
      child: RefreshIndicator(
        onRefresh: () async{
          setState((){
            _futureData = _service.readApi();
          });},
        child: FutureBuilder<List<ProductModel>>(
          future: _futureData,
          builder: (context, snapshot){
            if(snapshot.hasError){
              return _buildErrorMessage(snapshot.error.toString());


          }
          if (snapshot.hasData) {
            return _buildGridView(snapshot.data);
          }
          else{
            return _buildLoading();
          }

        },
      ),),);
  }
  

Widget _buildLoading(){

  bool isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

  double screenWidth = MediaQuery.of(context).size.width;

    return Skeletonizer(
      child: GridView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 1200? ((screenWidth - 1200) /2) :8,
      ),
      controller: _scroller,
      physics: BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _isGridStyle ? (isLandscape ? 4 : 2) : 1,
        childAspectRatio: _isGridStyle ? 2 / 3 : 5 /4,
      ),
      itemCount: 20 ,
      itemBuilder: (context, index) {
        return Card(
          child: Column(
            children: [
              Expanded(
                child: Container(
                  color: Colors.grey.shade200,
                  
                ),
              ),
              Padding(padding: const EdgeInsets.all(8.0),
              child: Text("title title title title title title",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,),),
             Padding(padding: const EdgeInsets.all(8.0),
             child: Text("price price ",
             maxLines: 1,
             overflow: TextOverflow.ellipsis,),),
            ],
          ),
        );
      },
    ));
  }

Widget _buildErrorMessage(String error){
    return Padding(
      padding:const EdgeInsets.all(8.0),
     child:Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Error $error"),
        FilledButton.icon(
         
          onPressed: () {
            setState(() {
              _futureData = _service.readApi();
            });
          },
          label: Text("RETRY"),
        ),
    
      ],
     ),
      
    );
    
  }
  Widget _buildGridView(List<ProductModel>?  items){
    
    bool isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    double screenWidth = MediaQuery.of(context).size.width;

    return GridView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 1200? ((screenWidth - 1200) /2) :8,
      ),
      controller: _scroller,
      physics: BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _isGridStyle ? (isLandscape ? 4 : 2) : 1,
        childAspectRatio: _isGridStyle ? 2 / 3 : 5 /4,
      ),
      
      itemCount: items!.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return InkWell(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (context) => ProductDetailScreen(item)));
          },  
        
       child: Card(
          child: Column(
            children: [
              Expanded(
                child: CachedNetworkImage(
                  imageUrl: item.images[0],
                  placeholder: (_, _) => Container(color: Colors.grey,),
                  errorWidget: (_, _, _) => Container(color: Colors.grey.shade800,),
                  fit: BoxFit.cover,
                  width: double.maxFinite,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
              child: Text(
                item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,),),
             Padding(padding: const EdgeInsets.all(8.0),
             child: Text("\$${item.price.toString()}",
             maxLines: 1,
             overflow: TextOverflow.ellipsis,),),
            ],
          ),
        ));
      },
    );
  } 
}