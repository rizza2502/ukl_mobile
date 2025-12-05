import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:ukl_com/models/book_model.dart';

class StarRating extends StatefulWidget {
  final double rating;
  final int starCount;
  final double size;
  final ValueChanged<double>? onRatingChanged;

  const StarRating({
    super.key,
    required this.rating,
    this.starCount = 5,
    this.size = 20,
    this.onRatingChanged,
  });

  @override
  _StarRatingState createState() => _StarRatingState();
}

class _StarRatingState extends State<StarRating> {
  late double currentRating;

  @override
  void initState() {
    super.initState();
    currentRating = widget.rating;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(widget.starCount, (index) {
        final starNumber = index + 1;

        return GestureDetector(
          onTap: () {
            setState(() {
              currentRating = starNumber.toDouble();
            });

            if (widget.onRatingChanged != null) {
              widget.onRatingChanged!(currentRating);
            }
          },
          child: Icon(
            Icons.star,
            size: widget.size,
            color: currentRating >= starNumber
                ? Colors.amber
                : Colors.grey,
          ),
        );
      }),
    );
  }
}

class CarouselWidget extends StatefulWidget {
  final List<BookModel> books;
  CarouselWidget({required this.books});

  @override
  _CarouselWidgetState createState() => _CarouselWidgetState();
}

class _CarouselWidgetState extends State<CarouselWidget> {
  late PageController controller;
  int currentPage = 0;
  Timer? autoTimer;

  Widget _buildImage(String path) {
    if (path.startsWith("data:image")) {
      return Image.memory(
        base64Decode(path.split(',').last),
        fit: BoxFit.cover,
      );
    } else {
      return Image.asset(
        path,
        fit: BoxFit.cover,
      );
    }
  }

  @override
  late List<double> userRatings;
  void initState() {
    super.initState();

    userRatings = widget.books.map((b) => b.voteAverage / 2).toList();

    controller = PageController(viewportFraction: 0.9);

    autoTimer = Timer.periodic(Duration(seconds: 3), (_) {
      if (controller.hasClients) {
        currentPage++;

        if (currentPage >= widget.books.length) {
          currentPage = 0;
        }

        controller.animateToPage(
          currentPage,
          duration: Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    autoTimer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color starColor = const Color(0xFF0B3D2E);

    return SizedBox(
      height: 180,
      child: PageView.builder(
        controller: controller,
        itemCount: widget.books.length,
        itemBuilder: (context, i) {
          final b = widget.books[i];

          return GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) {
                  return AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    title: Text(
                      b.title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    content: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: SizedBox(
                                height: 160,
                                width: 120,
                                child: _buildImage(b.posterPath),
                              )
                            ),
                          ),
                          SizedBox(height: 15),

                          Text(b.overview, style: TextStyle(fontSize: 14)),
                          SizedBox(height: 10),

                          Text("Publisher: ${b.publisher}",
                              style: TextStyle(fontSize: 14)),
                          Text("Status: ${b.status}",
                              style: TextStyle(fontSize: 14)),
                          SizedBox(height: 10),

                          Row(
                            children: [
                              Text("Rating: ",
                                  style: TextStyle(fontSize: 15)),
                              StarRating(
                                rating: userRatings[i],
                                starCount: 5,
                                size: 22,
                                onRatingChanged: (newRating) {
                                  setState(() {
                                    userRatings[i] = newRating;
                                  });
                                }
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: Text("Tutup"),
                      ),
                    ],
                  );
                },
              );
            },

            child: Card(
              color: const Color.fromARGB(255, 181, 204, 255),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  /// Gambar
                  ClipRRect(
                    borderRadius:
                        BorderRadius.horizontal(left: Radius.circular(12)),
                    child: SizedBox(
                      width: 120,
                      height: double.infinity,
                      child: _buildImage(b.posterPath),
                      
                    ),
                  ),

                  /// Detail
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          //JUDUL
                          Text(
                            b.title,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          
                          const SizedBox(height: 8),
                          
                          //OVERVIEW
                          Text(
                            b.overview,
                            style: const TextStyle(fontSize: 13),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),

                          const SizedBox(height: 8),

                          //RATING
                          StarRating(
                            rating: userRatings[i],   
                            starCount: 5,
                            size: 16,
                            onRatingChanged: (newRating) {
                              setState(() {
                                userRatings[i] = newRating;
                              });
                            }
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )
          );
        }
      )
    );
  }
}