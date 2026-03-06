import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:news_c17_online/models/news_response.dart';

class FullArticleScreen extends StatelessWidget {
  final Articles article;

  const FullArticleScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        centerTitle: true,
        title: Text(
          article.source?.name ?? "NEWS",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              article.title ?? "",
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                height: 1.3,
              ),
            ),
            SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.author ?? "Unknown Author",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[800],
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  article.publishedAt?.substring(0, 10) ?? "",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                FaIcon(FontAwesomeIcons.facebookF, size: 18),
                SizedBox(width: 20),
                FaIcon(FontAwesomeIcons.xTwitter, size: 18),
                SizedBox(width: 20),
                FaIcon(FontAwesomeIcons.shareNodes, size: 18),
                SizedBox(width: 20),
                FaIcon(FontAwesomeIcons.link, size: 18),
              ],
            ),
            SizedBox(height: 24),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: CachedNetworkImage(
                imageUrl: article.urlToImage ?? "",
                width: double.infinity,
                height: 230,
                fit: BoxFit.cover,
                placeholder: (context, url) => SizedBox(
                  height: 230,
                  child: Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => Container(
                  height: 230,
                  color: Colors.grey[200],
                  child: Icon(Icons.image_not_supported),
                ),
              ),
            ),
            SizedBox(height: 24),
            Text(
              article.content ?? article.description ?? "No content available.",
              style: GoogleFonts.poppins(
                fontSize: 16,
                height: 1.7,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
