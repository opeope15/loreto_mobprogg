import 'package:material_ui/material_ui.dart';
import 'package:loreto_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Each post has: a number of likes, a date, and either a placeholder,
    // a real image (imagePath), or nothing (Enhancement 1).
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Doctor Dum',
          postContent: 'Yare kayo sakin',
          date: 'October 11',
          numOfLikes: 100,
        ),
        NewsfeedCard(
          userName: 'Hulk',
          postContent: 'hahahah rawwwr',
          date: 'December 2',
          numOfLikes: 250,
          hasPlaceholder: true,
        ),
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
          imagePath: 'assets/images/iron_man.jpg',
        ),
        NewsfeedCard(
          userName: 'Natasha Romanoff',
          postContent: 'ily bruce and hawk mwah mwah',
          date: 'November 28',
          numOfLikes: 428,
          hasPlaceholder: true,
        ),
        NewsfeedCard(
          userName: 'Bruce Banner',
          postContent: 'hindi na ko si hulk promise',
          date: 'November 25',
          numOfLikes: 87,
        ),
        NewsfeedCard(
          userName: 'Thor Odinson',
          postContent: 'papa si loki nang gagaya na naman',
          date: 'November 20',
          numOfLikes: 1520,
        ),
        NewsfeedCard(
          userName: 'Peter Parker',
          postContent: 'ghahahha sabit sabit muna #FriendlyNeighbor',
          date: 'November 15',
          numOfLikes: 642,
          hasPlaceholder: true,
        ),
        NewsfeedCard(
          userName: 'Wanda Maximoff',
          postContent: '#wifedat',
          date: 'November 9',
          numOfLikes: 905,
        ),
        NewsfeedCard(
          userName: 'Carol Danvers',
          postContent: 'hEll0 aq to si Capt Marvel.',
          date: 'November 2',
          numOfLikes: 2210,
          hasPlaceholder: true,
        ),
      ],
    );
  }
}
