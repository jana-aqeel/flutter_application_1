import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Jana's Recipes",
          style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w400,
              color: Color.fromARGB(255, 255, 255, 255),
              fontStyle: FontStyle.italic),
        ),
        centerTitle: true,
      ),
      backgroundColor: const Color.fromARGB(255, 250, 200, 226),
      body: GridView.builder(
          itemCount: DummyMeals.length,
          primary: false,
          padding: const EdgeInsets.all(1),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: (205 / 300),
            crossAxisSpacing: 1,
            mainAxisSpacing: 1,
          ),
          itemBuilder: (context, index) {
            return Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 249, 240, 245),
                  borderRadius: BorderRadius.circular(15)),
              child: Column(
                children: [
                  SizedBox(
                      width: double.infinity,
                      height: 115,
                      child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(17), // Image border
                          child: SizedBox.fromSize(
                            size: const Size.fromRadius(48),
                            child: Image.network(
                                fit: BoxFit.cover, DummyMeals[index].imageU),
                          ))),
                  const SizedBox(
                    height: 8,
                  ),
                  Text(
                    DummyMeals[index].name,
                    style: const TextStyle(
                        fontStyle: FontStyle.italic,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 156, 0, 81)),
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  Expanded(
                    child: SizedBox(
                      height: 150,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Text(
                          DummyMeals[index].recipe,
                          style: const TextStyle(
                              fontSize: 11.5,
                              color: Color.fromARGB(255, 114, 2, 60)),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            );
          }),
    );
  }
}

// ignore: non_constant_identifier_names
final DummyMeals = [
  Meal(
      name: "Tomato Soup",
      imageU:
          "https://www.kimscravings.com/wp-content/uploads/2021/04/roasted-tomato-soup-resized-4.jpg",
      recipe:
          "Preheat the oven to 425 degrees F (220 degrees C). Line a sheet pan with foil. Spread vegetables out on the prepared pan. Drizzle with olive oil; toss to coat. Sprinkle salt and Italian seasoning evenly over vegetables. Roast vegetables in the preheated oven for 20 minutes. Fill a high-powered blender (such as a Vitamix) halfway with roasted vegetables and any accumulated juices. Cover and hold lid down with a potholder; pulse a few times before leaving on to blend, about 45 seconds. Pour into a saucepan. Repeat with remaining roasted vegetables. Pour water into the soup; add cream. Stir to combine and cook until heated through, about 3 minutes. Taste and adjust seasonings. Ladle into soup bowls. Garnish with basil and thyme, and sprinkle with crushed red pepper flakes if desired. Serve immediately."),
  Meal(
    name: "Samosas",
    imageU:
        'https://amiraspantry.com/wp-content/uploads/2023/03/samobsa-featured.jpg',
    recipe:
        "Add both flour salt and oil. Knead with luke warm milk. Set aside for ½ an hour. Heat oil in a sauce pan. Sauté onion till translate, add ginger and cook for another 1 minute. Now add mutton mince , cook for five minutes . add pepper powder, cumin seed, salt . allow the meat to cooMince should be dry. At last add pine nuts , parsley mix well and remove from the stove. Allow it to cool. Now fill mince in flatten round shape of dough and close the edges. Fry samosa until light golden.",
  ),
  Meal(
      name: "Shrimp Pasta",
      imageU:
          'https://cafedelites.com/wp-content/uploads/2016/10/Creamy-Tomato-Garlic-Butter-Shrimp-27-1.jpg',
      recipe:
          "Bring a large pot of lightly salted water to a boil. Add the pasta, and cook for 8 minutes, or until tender. Drain. In the container of a food processor, combine the garlic, onion and oregano. Pulse until finely chopped. Heat the olive oil in a large skillet over medium heat. Add the onion mixture; cook and stir until fragrant and almost golden. Mix in the tomatoes, basil, salt and pepper. Simmer for about 5 minutes while the pasta is cooking, stirring occasionally. Mix in spinach until it wilts, then just before the pasta is done, stir in the shrimp. Cook until heated through. Toss with pasta in a large serving bowl and mix in mozzarella cheese."),
  Meal(
    name: "Chicken Tikka Masala",
    imageU:
        "https://www.kitchensanctuary.com/wp-content/uploads/2019/09/Chicken-Tikka-Masala-square-FS-51-500x500.jpg",
    recipe:
        "Combine yogurt, lemon juice, 2 teaspoons cumin, cinnamon, cayenne, black pepper, ginger, and 1 teaspoon salt in a large bowl. Stir in chicken, cover, and refrigerate for 1 hour. Preheat a grill for high heat. Lightly oil the grill grate. Thread chicken onto skewers, and discard marinade. Grill until juices run clear, about 5 minutes on each side. Melt butter in a large heavy skillet over medium heat. Sauté garlic and jalapeño for 1 minute. Season with the remaining 2 teaspoons cumin, paprika, and remaining 1 teaspoon salt. Stir in tomato sauce and cream. Simmer on low heat until sauce thickens, about 20 minutes. Add grilled chicken, and simmer for 10 minutes. Transfer to a serving platter, and garnish with fresh cilantro. Serve over rice.",
  ),
  Meal(
    name: "Tiramisu",
    imageU:
        "https://www.culinaryhill.com/wp-content/uploads/2021/01/Tiramisu-Culinary-Hill-1200x800-1.jpg",
    recipe:
        "Whisk together egg yolks and sugar in a medium saucepan until well blended. Whisk in milk and cook over medium heat, stirring constantly, until mixture comes to a boil. Boil gently for 1 minute, then remove from the heat and allow to cool slightly. Cover tightly and chill in the refrigerator for 1 hour. Beat cream and vanilla in a medium bowl with an electric mixer until stiff peaks form. Remove egg yolk mixture from the refrigerator; add mascarpone cheese and whisk until smooth. Combine coffee and rum in a small bowl. Split ladyfingers half lengthwise and drizzle with the coffee mixture. Arrange 1/2 of the soaked ladyfingers in the bottom of a 7x11-inch dish. Spread 1/2 of the mascarpone mixture over the ladyfingers, then spread 1/2 of the whipped cream over top. Repeat layers once more. Sprinkle cocoa powder over top. Cover and refrigerate until set, 4 to 6 hours. Enjoy!",
  ),
  Meal(
    name: "Pancakes",
    imageU:
        'https://www.wholesomeyum.com/wp-content/uploads/2017/03/wholesomeyum-Low-Carb-Keto-Pancakes-Recipe-21-500x500.jpg',
    recipe:
        "Combine flour, sugar, baking powder, and salt in a large bowl. Make a well in the center, and pour in milk, oil, and egg. Mix until smooth. Heat a lightly oiled griddle or frying pan over medium-high heat. Pour or scoop batter onto the griddle, using approximately 1/4 cup for each pancake; cook until bubbles form and the edges are dry, 1 to 2 minutes. Flip and cook until browned on the other side. Repeat with remaining batter. Serve hot and enjoy!",
  ),
  Meal(
    name: "Mint Lemonade",
    imageU:
        "https://i0.wp.com/allthenourishingthings.com/wp-content/uploads/2020/07/Keto-Frozen-Mint-Lemonade-3.jpg?resize=800%2C1200&ssl=1",
    recipe:
        "Juice the lemons. Using a press juicer is the quickest way to juice lemons: it gets out the most juice and saves your fingers from tiring out from squeezing. The next best choice? A handheld citrus juicer. Blend the mint, sugar and water. Give it a whiz in the blender. Double strain it with a fine mesh strainer! This is the important part. You’ll want to strain the liquid twice to avoid floating sediment that forms from the blended mint. Mix the pitcher. Then mix it in a pitcher with the lemon juice and more cold water. Garnish with fresh mint! This is also important. Garnishing with another sprig of mint is important for getting the right mint aroma for each sip.",
  ),
  Meal(
      name: "Strawberry Mojito",
      imageU:
          'https://images.immediate.co.uk/production/volatile/sites/2/2023/03/Strawberry-mojito-50df20a.jpg?quality=90&resize=556,505',
      recipe:
          "Pour about 1/2 inch of sugar onto a small, shallow plate. Run a lime wedge around the rims of 8 cocktail glasses, then dip the rims into sugar to coat; set aside. Squeeze all the lime wedges into a sturdy glass pitcher. Toss juiced limes into the pitcher along with mint, strawberries, and 1 cup sugar. Crush with a muddler to release strawberry juice and mint oil. Stir in soda until sugar has dissolved. Pour into the prepared glasses over ice cubes to serve.")
];

class Meal {
  final String name;
  final String imageU;
  final String recipe;
  Meal({required this.name, required this.imageU, required this.recipe});
}
