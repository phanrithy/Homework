import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'dark_logic.dart';
import 'gridstyle_logic.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'person_detail_screen.dart';
import 'the_person_model.dart';
import 'person_sevice.dart';

class PersonScreen extends StatefulWidget {
  const PersonScreen({super.key});

  @override
  State<PersonScreen> createState() => _PersonScreenState();
}

class _PersonScreenState extends State<PersonScreen> {
  final _scroller = ScrollController();
  bool _showIcon = false;
  bool _isGridStyle = true;
  bool _dark = false;

  @override
  void initState() {
    super.initState();
    _scroller.addListener(() {
      if (_scroller.position.pixels > 500) {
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
        title: Text("Person Screen"),
      ),
      body: _buildBody(),
      floatingActionButton: _showIcon ? _buildFloating() : null,
    );
  }

  Widget _buildFloating() {
    return FloatingActionButton(
      shape: CircleBorder(),
      onPressed: () {
        _scroller.animateTo(
          0.0,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      },
      child: Icon(Icons.arrow_upward),
    );
  }

  final _service = PersonService();

  late Future<ThePersonModel> _futureData = _service.read();

  Widget _buildBody() {
    return Center(
      child: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            _futureData = _service.read();
          });
        },
        child: FutureBuilder<ThePersonModel>(
          future: _futureData,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return _buildErrorMessage(snapshot.error.toString());
            }

            if (snapshot.connectionState == ConnectionState.done) {
              return _buildGridView(snapshot.data );
            } else {
              return _buildLoading();
            }
          },
        ),
      ),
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
                Expanded(
                  child: Container(color: Colors.grey.shade200,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "title title title title title title",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "price price",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildGridView(ThePersonModel? data) {
    if (data == null) {
      return Center(child: Icon(Icons.list));
    }

    bool isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    double screenWidth = MediaQuery.of(context).size.width;

    final items = data.results;

    return GridView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 1200 ? ((screenWidth - 1200) / 2) : 8,
      ),
      controller: _scroller,
      physics: BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _isGridStyle ? (isLandscape ? 4 : 2) : 1,
        childAspectRatio: _isGridStyle ? 2 / 3 : 5 / 4,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return InkWell(
          onTap: (){
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => PersonDetailScreen(item.id.toString()))
            );
          },
          child: Card(
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(8),
                    child: CachedNetworkImage(
                      imageUrl: "https://image.tmdb.org/t/p/w500/" + item.profilePath,
                      placeholder: (_, _) => Container(color: Colors.grey),
                      errorWidget: (_, _, _) =>
                          Container(color: Colors.grey.shade800),
                      fit: BoxFit.cover,
                      width: double.maxFinite,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // Padding(
                //   padding: const EdgeInsets.all(8.0),
                //   child: Text(
                //     "USD ${item.price}",
                //     maxLines: 1,
                //     overflow: TextOverflow.ellipsis,
                //   ),
                // ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildErrorMessage(String error) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Error $error"),
          FilledButton.icon(
            onPressed: () {
              setState(() {
                _futureData = _service.read();
              });
            },
            label: Text("RETRY"),
          ),
        ],
      ),
    );
  }
}
