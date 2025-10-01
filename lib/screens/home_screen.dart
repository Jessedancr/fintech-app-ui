import 'package:fintech_app_ui/widgets/home_screen_menu_button.dart';
import 'package:fintech_app_ui/widgets/transaction_tile.dart';
import 'package:fintech_app_ui/widgets/your_cards.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List transactionTileData = [
      {
        'backgroundColor': Color(0xFF57BF9C),
        'iconBackgroundColor': Color(0xFF3E8970),
        'price': '\$-3456.79',
        'title': 'food',
      },
      {
        'backgroundColor': Color(0xFF9378BF),
        'iconBackgroundColor': Color(0xFFC09FF8),
        'price': '\$-4530.45',
        'title': 'Transport',
      },
    ];
    return SafeArea(
      child: Scaffold(
        // APPBAR
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: SvgPicture.asset('assets/bell_icon.svg'),
            ),
          ],
          title: SvgPicture.asset('assets/hamburger_icon.svg'),
        ),

        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BALANCE
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your Balance',
                    style: TextStyle(fontSize: 17, color: Color(0xFF838383)),
                  ),

                  Text(
                    '\$1 31 713.11',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),

              // * WITHDRAW X DEPOSIT BUTTONS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  HomeScreenMenuButton(
                    icon: SvgPicture.asset('assets/arrow_diagonal_up.svg'),
                    title: 'Withdraw',
                  ),
                  HomeScreenMenuButton(
                    icon: SvgPicture.asset('assets/arrow_diagonal_down.svg'),
                    title: 'Deposit',
                  ),
                ],
              ),
              SizedBox(height: 15),

              // CARDS
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your cards',
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF838383),
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  SizedBox(height: 20),

                  YourCards(),
                ],
              ),
              SizedBox(height: 150),

              // * Your transactions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Transactions',
                    style: TextStyle(fontSize: 14, color: Color(0xFF838383)),
                  ),
                  Text(
                    'View All >',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFFF9D16B),
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFFF9D16B),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),

              // * Transaction tiles
              SizedBox(
                height: 180,
                child: ListView.builder(
                  itemCount: transactionTileData.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6.0),
                      child: TransactionTile(
                        backgroundColor:
                            transactionTileData[index]['backgroundColor'],
                        iconBackgroundColor:
                            transactionTileData[index]['iconBackgroundColor'],
                        price: transactionTileData[index]['price'],
                        title: transactionTileData[index]['title'],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
