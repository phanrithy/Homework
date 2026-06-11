import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'movie_detail_model.dart';
import 'movie_service.dart';
import 'url_util.dart';

class MovieDetailScreen extends StatefulWidget {
  String movieId;

  MovieDetailScreen(this.movieId);

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  final _urlUtil = UrlUtil();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Movie Detail")),
      body: _buildBody(),
    );
  }

  final _service = MovieService();

  late Future<MovieDetailModel> _futureData = _service.get(this.widget.movieId);

  Widget _buildBody() {
    return Center(
      child: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            _futureData = _service.get(this.widget.movieId);
          });
        },
        child: FutureBuilder<MovieDetailModel>(
          future: _futureData,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return _buildErrorMessage(snapshot.error.toString());
            }

            if (snapshot.connectionState == ConnectionState.done) {
              return _buildListView(snapshot.data);
            } else {
              return _buildSkeletonLoading();
            }
          },
        ),
      ),
    );
  }

  Widget _buildListView(MovieDetailModel? item) {
    if (item == null) {
      return Center(child: Icon(Icons.list));
    }

    return ListView(
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.all(8),
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(8),
          child: CachedNetworkImage(
            imageUrl: "https://image.tmdb.org/t/p/w500/" + item.posterPath,
            placeholder: (_, _) => Container(color: Colors.grey),
            errorWidget: (_, _, _) => Container(color: Colors.grey.shade800),
            fit: BoxFit.cover,
            width: double.maxFinite,
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Card(
                child: ListTile(
                  leading: Icon(Icons.movie),
                  title: Text(item.title),
                ),
              ),
            ),
            Card(
              color: Theme.of(context).colorScheme.inversePrimary,
              child: IconButton(
                onPressed: () {
                  final String number = "+85520333444";
                  _urlUtil.open("tel:$number");
                },
                icon: Icon(Icons.call),
              ),
            ),
          ],
        ),
        Card(child: ListTile(title: Text(item.overview))),
        FilledButton.icon(
          onPressed: () {},
          label: Text("WATCH NOW"),
          icon: FaIcon(FontAwesomeIcons.play),
        ),
      ],
    );
  }

  Widget _buildSkeletonLoading() {
    return Skeletonizer(
      child: ListView(
        padding: EdgeInsets.all(8),
        children: [
          Container(
            width: double.maxFinite,
            height: 600,
            color: Colors.grey,
          ),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: ListTile(
                    leading: Icon(Icons.movie),
                    title: Text("asd asd a dsad sad adas"),
                  ),
                ),
              ),
              Card(
                child: IconButton(
                  onPressed: () {
                  },
                  icon: Icon(Icons.call),
                ),
              ),
            ],
          ),
          Card(child: ListTile(title: Text("as da dsa dsa das dsa dsd ad sda"))),
          FilledButton.icon(
            onPressed: () {},
            label: Text("WATCH NOW"),
            icon: FaIcon(FontAwesomeIcons.play),
          ),
        ],
      ),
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
                _futureData = _service.get(this.widget.movieId);
              });
            },
            label: Text("RETRY"),
          ),
        ],
      ),
    );
  }
}
