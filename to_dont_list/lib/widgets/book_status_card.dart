import 'package:flutter/material.dart';
import 'package:to_dont_list/objects/books.dart';
import 'package:to_dont_list/widgets/book_list_item.dart';

class BookStatusCard extends StatefulWidget{
  const BookStatusCard({
    super.key,
    required this.status,
    required this.books,
    required this.onStatusChanged,
    required this.onDeleteItem
  });
  final BookStatus status;
  final List<Books> books;
  final BookStatusChangedCallback onStatusChanged;
  final BookRemovedCallback onDeleteItem;

  @override
  State<BookStatusCard> createState() => _BookStatusCardState();
}

class _BookStatusCardState extends State<BookStatusCard> {
  final List<Books> booksWithStatus = [];

  List<Books> findBooksWithStatus(){
    String comparison;
    if (widget.status == BookStatus.finished){
      comparison = "read";
    }else if (widget.status == BookStatus.started){
      comparison = "reading";
    }else{
      comparison = "new";
    }
    
    for (var book in widget.books){
      String stat = book.getStatus();
      if (stat == comparison){
        booksWithStatus.add(book);
      }
    }
    return booksWithStatus;
  }

  @override
  Widget build(BuildContext context){
    findBooksWithStatus();
    return Card(
      child: Column(
        children:[
          Text("${widget.status}"),
          ListView(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            children: booksWithStatus.map((book) {
              return BookListItem(
                book: book,
                onStatusChanged: widget.onStatusChanged,
                onDeleteItem: widget.onDeleteItem,
              );
            }).toList(),
          ),
        ]
      ),
    );
  }
}