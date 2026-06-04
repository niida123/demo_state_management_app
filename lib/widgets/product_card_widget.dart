import 'package:flutter/material.dart';

class ProductCardWidget extends StatelessWidget {
  String? leading, title, subtitle;
  Icon? icon;
  VoidCallback? onClickIcon;
  ProductCardWidget({super.key,
    this.leading,
    this.title,
    this.subtitle,
    this.onClickIcon
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 5, right: 16, left: 16),
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 5,
            blurRadius: 7,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: ListTile(
        leading: Text(leading ?? '', style: TextStyle(fontSize: 20)),
        title: Text(title ?? '', style: TextStyle(fontSize: 20)),
        subtitle: Text(subtitle ?? '', style: TextStyle(fontSize: 15)),
        trailing: IconButton(
          onPressed: onClickIcon,
          icon: Icon(Icons.delete),
          color: Colors.red,
        ),
      ),
    );
  }
}
