// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../bloc/home_bloc.dart';

// class HomePage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     context.read<HomeBloc>().add(FetchImages());

//     return Scaffold(
//       appBar: AppBar(title: Text("Home")),
//       body: BlocBuilder<HomeBloc, HomeState>(
//         builder: (context, state) {
//           if (state is HomeLoading) {
//             return Center(child: CircularProgressIndicator());
//           } else if (state is HomeLoaded) {
//             return ListView.builder(
//               itemCount: state.images.length,
//               itemBuilder: (context, index) {
//                 final img = state.images[index];
//                 return Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Image.network(
//                         img['download_url'],
//                         width: double.infinity,
//                         fit: BoxFit.cover,
//                       ),
//                       SizedBox(height: 8),
//                       Text(
//                         img['author'],
//                         style: GoogleFonts.montserrat(
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black,
//                         ),
//                       ),
//                       Text(
//                         "Image ID: ${img['id']}",
//                         style: GoogleFonts.montserrat(
//                           fontWeight: FontWeight.w400,
//                           color: Colors.grey[700],
//                         ),
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             );
//           } else if (state is HomeError) {
//             return Center(child: Text(state.message));
//           }
//           return Container();
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/home_bloc.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Trigger fetching images once when page loads
    context.read<HomeBloc>().add(FetchImages());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is HomeLoaded) {
            return ListView.builder(
              padding: EdgeInsets.all(8),
              itemCount: state.images.length,
              itemBuilder: (context, index) {
                final img = state.images[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(
                        img['download_url'],
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      SizedBox(height: 8),
                      Text(
                        img['author'],
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        "Image ID: ${img['id']}",
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w400,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          } else if (state is HomeError) {
            return Center(child: Text(state.message));
          }
          return Container();
        },
      ),
    );
  }
}

