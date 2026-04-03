import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

void main() {
  runApp(MaterialApp(
    home: BookListScreen(),
  ));
}

class BookListScreen extends StatelessWidget {
  final List<Map<String, String>> books = [
    {
      'title': 'Algorithms to Live By: The Computer Science of Human Decisions',
      'author': 'Brian Christian',
      'description':
          'This book explores how algorithms used in computer science can be applied to everyday human decisions, such as choosing the best option, managing time, and dealing with uncertainty, offering practical strategies for smarter living.',
      'pdf': 'assets/pdf/algorithms.pdf'
    },
    {
      'title': 'Beginning Programming All-in-One Desk Reference for Dummies',
      'author': 'Wallace Wang',
      'description':
          'A comprehensive beginner-friendly guide that introduces fundamental programming concepts, explains how software works, and helps readers build a solid foundation across multiple programming topics and real-world applications.',
      'pdf': 'assets/pdf/programming_dummies.pdf'
    },
    {
      'title':
          'Streamlit for Data Science: Create interactive data apps in Python',
      'author': 'Tyler Richards',
      'description':
          'This book teaches how to quickly build and deploy interactive data applications using Python and Streamlit, enabling data scientists to visualize models, present insights, and create user-friendly dashboards efficiently.',
      'pdf': 'assets/pdf/streamlit.pdf'
    },
    {
      'title': 'Python Crash Course',
      'author': 'Eric Matthes',
      'description':
          'A fast-paced introduction to Python programming that guides beginners from basic syntax to building real projects such as games, data visualizations, and web applications in a practical and engaging way.',
      'pdf': 'assets/pdf/python_crash_course.pdf'
    },
    {
      'title': 'Clean Code: A Handbook of Agile Software Craftsmanship',
      'author': 'Robert C. Martin',
      'description':
          'This book emphasizes the importance of writing clean, readable, and maintainable code by following best practices and principles that improve software quality and developer productivity.',
      'pdf': 'assets/pdf/clean_code.pdf'
    },
    {
      'title': 'The Pragmatic Programmer',
      'author': 'Andrew Hunt',
      'description':
          'A classic guide for software developers that focuses on practical thinking, problem-solving, and improving coding habits to become more efficient, adaptable, and professional in software development.',
      'pdf': 'assets/pdf/pragmatic_programmer.pdf'
    },
    {
      'title':
          'Hands-On Machine Learning with Scikit-Learn, Keras, and TensorFlow',
      'author': 'Aurélien Géron',
      'description':
          'A practical guide to machine learning and deep learning that covers key concepts and tools, helping readers build intelligent systems using popular Python libraries like Scikit-Learn, Keras, and TensorFlow.',
      'pdf': 'assets/pdf/machine_learning.pdf'
    },
    {
      'title': 'Deep Learning with Python',
      'author': 'François Chollet',
      'description':
          'This book provides an intuitive introduction to deep learning concepts and demonstrates how to implement neural networks using Python and Keras for real-world applications.',
      'pdf': 'assets/pdf/deep_learning.pdf'
    },
    {
      'title': 'Data Science for Business',
      'author': 'Foster Provost',
      'description':
          'A foundational book that explains how data science techniques can be applied to solve business problems and support better decision-making through data-driven insights.',
      'pdf': 'assets/pdf/data_science_business.pdf'
    },
    {
      'title': 'Artificial Intelligence: A Guide for Thinking Humans',
      'author': 'Melanie Mitchell',
      'description':
          'This book offers a clear and critical overview of artificial intelligence, explaining how it works, its current limitations, and its potential impact on society and the future.',
      'pdf': 'assets/pdf/artificial_intelligence.pdf'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book List')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(books[index]['title']!),
            subtitle: Text(books[index]['author']!),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookDetailScreen(
                    title: books[index]['title']!,
                    author: books[index]['author']!,
                    description: books[index]['description']!,
                    pdfPath: books[index]['pdf']!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class BookDetailScreen extends StatelessWidget {
  final String title;
  final String author;
  final String description;
  final String pdfPath;

  BookDetailScreen({
    required this.title,
    required this.author,
    required this.description,
    required this.pdfPath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: $title',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Author: $author',
                style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
            SizedBox(height: 12),
            Text('Description:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(description, style: TextStyle(fontSize: 16)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Back'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReadingBookFile(pdfPath: pdfPath),
                  ),
                );
              },
              child: Text('Read the book'),
            ),
          ],
        ),
      ),
    );
  }
}

class ReadingBookFile extends StatelessWidget {
  final String pdfPath;

  ReadingBookFile({required this.pdfPath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Read Book'),
      ),
      body: SfPdfViewer.asset(
        pdfPath,
        onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
          // Show an error dialog or message
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text('Error'),
                content: Text('Failed to load PDF: ${details.error}'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text('OK'),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
