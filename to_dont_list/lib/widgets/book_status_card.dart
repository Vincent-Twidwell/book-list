import 'package:flutter/material.dart';
import 'package:to_dont_list/objects/books.dart';
import 'package:to_dont_list/widgets/book_list_item.dart';

class BookStatusView extends StatefulWidget{
  const BookStatusView({
    super.key,
    required this.status,
    required this.books,
    required this.onStatusChanged,
    required this.onDeleteItem,
    required this.title,
  });
  final BookStatus status;
  final List<Books> books;
  final BookStatusChangedCallback onStatusChanged;
  final BookRemovedCallback onDeleteItem;
  final String title;

  @override
  State<BookStatusView> createState() => _BookStatusViewState();
}

class _BookStatusViewState extends State<BookStatusView> {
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
      if (stat == comparison && !booksWithStatus.contains(book)){
        booksWithStatus.add(book);
      }
    }
    return booksWithStatus;
  }

  @override
  Widget build(BuildContext context){
    findBooksWithStatus();
    return Card.outlined(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
        child: Column(
          children:[
            Text(widget.title, textAlign: TextAlign.left,),
            Column(
              spacing: 8.0,
              children: booksWithStatus.map((book) {
                return BookListItem(
                  book: book,
                  onStatusChanged: widget.onStatusChanged,
                  onDeleteItem: widget.onDeleteItem,
                );
              }).toList(),
            ),
          ]
        )
      )
    );
  }
}