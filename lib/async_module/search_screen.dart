import 'package:flutter/material.dart';
import 'product_screen.dart';
import 'dark_logic.dart';
import 'gridstyle_logic.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'product_detail_screen.dart'; 
import 'product_service.dart';
import 'product_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}


class _SearchScreenState extends State<SearchScreen> {
  final _scroller = ScrollController();
  bool _showIcon = false;
  bool _isGridStyle = true;
  bool _dark = false;


  void initState() {
    super.initState();
    _scroller.addListener(() {
      if(_scroller.position.pixels > 500){
        setState(() {
          _showIcon = true;
        });
      }
      else{
        setState(() {
          _showIcon = false;
        });
      } 
    });
  }

final _searchCtrl = TextEditingController();

  @override
    Widget build(BuildContext context){

      _dark = context.watch<DarkLogic>().dark;
      _isGridStyle = context.watch<GridStyleLogic>().isGridStyle;

      return Scaffold(
        appBar: AppBar(
          title: TextField(
            controller: _searchCtrl,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: "Search",
            ),
            onSubmitted: (text){
              setState(() {
                _futureData = _service.search(_searchCtrl.text.trim());
              });
            },
          ),
        ),
        body: _buildBody(),
        floatingActionButton: _showIcon ? _buildFloating() : null,
      );
    }

  Widget _buildFloating(){
    return FloatingActionButton(
    shape: CircleBorder(), 
    onPressed: () {
      _scroller.animateTo(
      0.0,
       duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut);
    },
    child: Icon(Icons.arrow_upward),
    );
  }

final _service = Product();
late Future<List<ProductModel>> _futureData = _service.search(
  _searchCtrl.text.trim(),
);
  
  Widget _buildBody(){
    return Center(
      child: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            _futureData = _service.search(_searchCtrl.text.trim());
          });
        },
        child: FutureBuilder<List<ProductModel>>(
        future: _futureData, 
        builder: (context, snapshot){
        if(snapshot.hasError){
          return _buildErrorMessage(snapshot.error.toString());
        }

        if(snapshot.connectionState == ConnectionState.done){
          return _buildGridView(snapshot.data!);
        }
        else{
          return _buildLoading();
        }
      }) 
        )
      );
  }

  Widget _buildLoading() {
    bool isLandscape = 
    MediaQuery.of(context).orientation == Orientation.landscape;
    double screenWidth = MediaQuery.of(context).size.width;
    return Skeletonizer(
      child: GridView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth > 1200 ? ((screenWidth - 1200) / 2) : 8,
        ),
        controller: _scroller,
        physics: BouncingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: _isGridStyle ? (isLandscape ? 4 : 2) : 1,
          childAspectRatio: _isGridStyle ? 2 / 3 : 5 / 4,
        ),
        itemCount: 20,
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              children: [
                Expanded(child: Container(color: Colors.grey.shade200,),
                ),
                Padding(padding: const EdgeInsets.all(8.0),
                child: Text(
                  "title title title title title title",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  ),
                ),
                Padding(padding: const EdgeInsets.all(8.0),
                child: Text(
                  "price price",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        }
      ),
    );
  }

  Widget _buildGridView(List<ProductModel>? items){
    if(items == null){
      return Center(child: Icon(Icons.list),);
    }

    bool isLandscaope = MediaQuery.of(context).orientation == Orientation.landscape;

    double screenWidth = MediaQuery.of(context).size.width;

    return GridView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 1200 ? ((screenWidth - 1200) / 2) : 8,
      ),
    controller: _scroller,
    physics: BouncingScrollPhysics(), 
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: _isGridStyle ? (isLandscaope ? 4 : 2) : 1,
      childAspectRatio: _isGridStyle ? 2 /3 : 5 / 4,),
    itemCount: items.length,
    itemBuilder: (context, index){
      final item = items[index];

      return InkWell(
        onTap: (){
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => ProductDetailScreen(item)),
          );
        },
      // ignore: dead_code
      child: Card(
        child: Column(
          children: [
            Expanded(child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(8.0),
              child: CachedNetworkImage(imageUrl: item.images[0],
              placeholder: (context, url) => Container(color: Colors.grey),
              errorWidget: (context, url, error) => Container(color: Colors.grey.shade800),
              fit: BoxFit.cover,
              width: double.maxFinite,
              ),
              ),
              ),

              Padding(padding: const EdgeInsets.all(8.0),
              child: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis,),
              ),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text("USD ${item.price}", 
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              ),
              ),
          ],
        )
      ),
      );
    },
    ); 
  }
  
  Widget _buildErrorMessage(String error){
    return Padding(padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Error $error"),
          FilledButton.icon(onPressed: (){
            setState(() {
              _futureData = _service.search(_searchCtrl.text.trim());
            });
          },
          label: Text("RETRY"),
          ),
        ],
      ),
    );
  }

  }