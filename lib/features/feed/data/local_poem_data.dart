import '../model/poem.dart';

class LocalPoemData {
  const LocalPoemData._();

  static const poems = <Poem>[
    Poem(
      id: 'morning-archive',
      title: 'Morning Archive',
      author: 'Elena Vale',
      readTime: '2 min read',
      accentColor: 0xFFE4B768,
      body:
          'The kettle hums like a small planet\n'
          'learning the gravity of steam.\n'
          'At the window, light folds itself\n'
          'into the blue sleeve of the street.\n\n'
          'I keep one bright hour untouched,\n'
          'a note pressed between two pages,\n'
          'so the day can open slowly\n'
          'and still remember how to sing.',
    ),
    Poem(
      id: 'neon-rain',
      title: 'Neon Rain',
      author: 'Arman Lyle',
      readTime: '3 min read',
      accentColor: 0xFF63C6B3,
      body:
          'Rain writes in neon on the avenue,\n'
          'each drop a brief electric vow.\n'
          'Taxis bloom and vanish,\n'
          'yellow ghosts beneath a glassy sky.\n\n'
          'We walk home through borrowed weather,\n'
          'hands warm with unsent words,\n'
          'letting the city rinse our silence\n'
          'until it shines.',
    ),
    Poem(
      id: 'paper-moon',
      title: 'Paper Moon',
      author: 'Mira Sato',
      readTime: '2 min read',
      accentColor: 0xFFB98CFF,
      body:
          'Tonight the moon is paper-thin,\n'
          'creased by the branches overhead.\n'
          'I could fold it into a boat\n'
          'and send it down the river of roofs.\n\n'
          'Some wishes need no thunder.\n'
          'They travel best in quiet shapes,\n'
          'silver, slight, and certain\n'
          'as breath against the dark.',
    ),
    Poem(
      id: 'salt-room',
      title: 'The Salt Room',
      author: 'Noah Ives',
      readTime: '4 min read',
      accentColor: 0xFF8E3652,
      body:
          'The sea keeps a room inside us,\n'
          'blue-walled, salt-floored, never locked.\n'
          'There, every grief removes its shoes\n'
          'and listens to the tide.\n\n'
          'I have learned to visit gently,\n'
          'to leave one shell beside the lamp,\n'
          'to let old water do its work\n'
          'without asking it for names.',
    ),
    Poem(
      id: 'afterlight',
      title: 'Afterlight',
      author: 'Iris Chen',
      readTime: '3 min read',
      accentColor: 0xFFFF9F7A,
      body:
          'After sunset, the room remembers\n'
          'all the gold it used to hold.\n'
          'Chairs soften at their edges,\n'
          'books become small doors.\n\n'
          'Stay until the lamps come on.\n'
          'There is a kindness in the pause,\n'
          'a second dusk inside the first,\n'
          'where even shadows rest.',
    ),
  ];
}
