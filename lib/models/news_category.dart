/// UI label + NewsAPI `category` query value.
/// Allowed API values: business, entertainment, general, health, science, sports, technology.
enum NewsCategory {
  technology('Technology', 'technology'),
  business('Business', 'business'),
  sports('Sports', 'sports'),
  health('Health', 'health'),
  science('Science', 'science');

  const NewsCategory(this.displayName, this.apiValue);

  final String displayName;
  final String apiValue;
}
