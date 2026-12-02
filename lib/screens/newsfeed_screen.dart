import 'package:material_ui/material_ui.dart';
import 'package:loreto_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Steve Rogers',
          postContent: 'Kaya ko to gawin araw-araw! #AvengersAssemble',
          date: '2 hours ago',
          numOfLikes: 10,
        ),

        NewsfeedCard(
          userName: 'Tony Stark',
          postContent: 'Ako si Iron Man. #MayamanAtPogiAtTaongBakal',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
        ),
      ],
    );
  }
}
