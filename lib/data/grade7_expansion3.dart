import '../models/lesson_model.dart';

const grade7Expansion3Lessons = <String, LearningLesson>{
  'Introduction to Agriculture': LearningLesson(
    title: 'Introduction to Agriculture',
    subject: 'Agriculture',
    grade: 7,
    duration: '40 minutes',
    introduction: 'Agriculture is the science, art and practice of growing crops and rearing animals for food, income, raw materials and other useful purposes. It includes the activities carried out before production, during production and after harvesting or animal rearing. Agriculture is important to every community because it supplies many things people use every day.',
    objectives: [
      'Define agriculture in simple terms.',
      'Identify the main branches and activities of agriculture.',
      'Explain the importance of agriculture to individuals, communities and The Gambia.',
      'Distinguish crop production from animal production.',
      'Recognise examples of agricultural products used in everyday life.'
    ],
    keyTerms: [
      'Agriculture: the science, art and practice of crop production, animal rearing and related activities.',
      'Crop: a plant grown and managed by people for a useful purpose.',
      'Livestock: domesticated farm animals kept for useful products or services.',
      'Horticulture: the growing of fruits, vegetables, flowers and ornamental plants.',
      'Agribusiness: business activities involved in supplying farm inputs, producing, processing, transporting and selling agricultural products.',
      'Farmer: a person who manages or carries out crop or animal production.'
    ],
    sections: [
      LessonSection(
        heading: 'Meaning and scope of agriculture',
        body: 'Agriculture is more than planting seeds or keeping animals. It includes preparing land, selecting seeds and breeds, planting, feeding and caring for animals, controlling pests and diseases, harvesting, storing, processing and marketing farm products. It also includes services and businesses that support farmers, such as supplying tools, seeds, fertilisers, veterinary care and transport.',
        localExample: 'A rice farmer may prepare a field, obtain seed, plant and weed the crop, harvest the rice, dry and store the grain, and sell some of the harvest. Each activity is part of the wider agricultural process.'
      ),
      LessonSection(
        heading: 'Main branches of agriculture',
        body: 'Crop production deals with growing useful plants such as rice, maize, millet, groundnut, vegetables and fruit trees. Animal production deals with rearing livestock such as cattle, sheep, goats, poultry and pigs. Horticulture focuses on fruits, vegetables, flowers and ornamental plants. Forestry involves managing trees and forest resources. Fisheries and aquaculture involve catching fish and farming fish or other aquatic organisms. Agricultural engineering applies tools, machines, structures and technology to farm work. Agricultural economics and extension help farmers make business decisions and learn improved practices.',
        localExample: 'In The Gambia, examples include rice and groundnut farming, vegetable gardening, fruit orchards, cattle and small-ruminant keeping, poultry production and fishing.'
      ),
      LessonSection(
        heading: 'Importance of agriculture',
        body: 'Agriculture provides food such as cereals, vegetables, fruits, meat, milk and eggs. It creates employment for farmers, farm workers, traders, transporters, processors and people who supply farm inputs. It provides raw materials for industries, including groundnuts for oil processing and cotton for textiles. Agriculture generates income for households and can earn revenue through trade. It also supports rural communities and contributes to national development.',
        localExample: 'Groundnuts, rice, vegetables, livestock and fish support household food needs and livelihoods in many Gambian communities. Selling surplus produce can help families pay for school materials, health care and other needs.'
      ),
      LessonSection(
        heading: 'Agriculture in everyday life',
        body: 'Many everyday products come directly or indirectly from agriculture. Plant products include grains, fruits, vegetables, cooking oils, cotton and animal feeds. Animal products include meat, milk, eggs, hides, skins, manure and, in some settings, draught power. Agricultural by-products can also be useful: crop residues may feed animals or be composted, while manure can improve soil when properly handled. Food must be produced, stored and handled safely to reduce waste and contamination.',
        localExample: 'Rice and millet are foods; groundnut can be eaten or processed into oil; mangoes and oranges are fruits; poultry provides eggs and meat; and well-managed animal manure can be used in gardens.'
      ),
      LessonSection(
        heading: 'Agriculture and responsible resource use',
        body: 'Agriculture depends on natural and human resources. Farmers need to use soil and water carefully, protect useful trees and vegetation, avoid unnecessary pollution and manage livestock responsibly. Good practices include maintaining soil cover, using water efficiently, choosing suitable crops, storing chemicals safely and following label instructions. Agriculture should meet present needs while protecting the ability of future generations to produce food.',
        localExample: 'A school garden can conserve water by watering near plant roots, using mulch to reduce evaporation, composting suitable plant waste and keeping tools and farm chemicals safely stored.'
      )
    ],
    activity: 'In groups, make a “farm to table” chart showing how one local product—such as rice, groundnut, maize, milk, eggs or vegetables—moves from production to the consumer. Identify at least four people or activities involved. Then list three ways agriculture benefits your community.',
    homework: [
      'Define agriculture in your own words.',
      'State four activities that are included in agriculture.',
      'Name four branches of agriculture and explain what each studies or does.',
      'Give five ways agriculture is important to The Gambia.',
      'List five agricultural products or by-products used in your household.',
      'Suggest three ways a school garden can use resources responsibly.'
    ],
    questions: [
      QuizQuestion(
        question: 'Which statement best describes agriculture?',
        options: ['Only selling food in a market', 'Growing crops, rearing animals and related activities', 'Only cutting trees', 'Only cooking meals'],
        correctIndex: 1,
        explanation: 'Agriculture includes crop production, animal rearing and related activities such as processing and marketing.'
      ),
      QuizQuestion(
        question: 'Which branch mainly deals with growing fruits and vegetables?',
        options: ['Horticulture', 'Mining', 'Carpentry', 'Fishing only'],
        correctIndex: 0,
        explanation: 'Horticulture focuses on fruits, vegetables, flowers and ornamental plants.'
      ),
      QuizQuestion(
        question: 'Which of the following is an example of livestock?',
        options: ['Groundnut', 'Maize', 'Goat', 'Cassava'],
        correctIndex: 2,
        explanation: 'A goat is a domesticated farm animal kept for useful products such as meat, milk or income.'
      ),
      QuizQuestion(
        question: 'One important contribution of agriculture to the economy is that it:',
        options: ['Creates employment and income', 'Stops all trade', 'Uses no natural resources', 'Produces only machines'],
        correctIndex: 0,
        explanation: 'Agriculture provides jobs and income through production, processing, transport, input supply and marketing.'
      ),
      QuizQuestion(
        question: 'Which practice shows responsible use of agricultural resources?',
        options: ['Leaving taps running', 'Burning all crop residues', 'Using mulch to reduce water loss', 'Dumping chemicals into drains'],
        correctIndex: 2,
        explanation: 'Mulching helps conserve soil moisture and can protect the soil surface.'
      )
    ],
  ),
};
