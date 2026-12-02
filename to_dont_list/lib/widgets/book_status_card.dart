import 'package:flutter/material.dart';
import 'package:to_dont_list/objects/books.dart';
import 'package:to_dont_list/widgets/book_list_item.dart';

class BookStatusCard extends Card {
  BookStatusCard({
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
  List<Books> booksWithStatus = [];
  List<Books> findBooksWithStatus(){
    String comparison;
    if (status == BookStatus.finished){
      comparison = "read";
    }else if (status == BookStatus.started){
      comparison = "reading";
    }else{
      comparison = "new";
    }
    
    for (var book in books){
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        children:[
          ListView(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            children: booksWithStatus.map((book) {
              return BookListItem(
                book: book,
                onStatusChanged: onStatusChanged,
                onDeleteItem: onDeleteItem,
              );
            }).toList(),
          ),
        ]
      ),
    );
  }
}