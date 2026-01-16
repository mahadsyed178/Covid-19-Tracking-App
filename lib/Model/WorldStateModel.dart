/// updated : 1768243845384
/// cases : 704753890
/// todayCases : 0
/// deaths : 7010681
/// todayDeaths : 0
/// recovered : 675619811
/// todayRecovered : 790
/// active : 22123398
/// critical : 34794
/// casesPerOneMillion : 90413
/// deathsPerOneMillion : 899.4
/// tests : 7026505313
/// testsPerOneMillion : 884400.59
/// population : 7944935131
/// oneCasePerPeople : 0
/// oneDeathPerPeople : 0
/// oneTestPerPeople : 0
/// activePerOneMillion : 2784.59
/// recoveredPerOneMillion : 85037.8
/// criticalPerOneMillion : 4.38
/// affectedCountries : 231

class WorldStateModel {
  final num? updated;
  final num? cases;
  final num? todayCases;
  final num? deaths;
  final num? todayDeaths;
  final num? recovered;
  final num? todayRecovered;
  final num? active;
  final num? critical;
  final num? casesPerOneMillion;
  final num? deathsPerOneMillion;
  final num? tests;
  final num? testsPerOneMillion;
  final num? population;
  final num? oneCasePerPeople;
  final num? oneDeathPerPeople;
  final num? oneTestPerPeople;
  final num? activePerOneMillion;
  final num? recoveredPerOneMillion;
  final num? criticalPerOneMillion;
  final num? affectedCountries;

  WorldStateModel({
    this.updated,
    this.cases,
    this.todayCases,
    this.deaths,
    this.todayDeaths,
    this.recovered,
    this.todayRecovered,
    this.active,
    this.critical,
    this.casesPerOneMillion,
    this.deathsPerOneMillion,
    this.tests,
    this.testsPerOneMillion,
    this.population,
    this.oneCasePerPeople,
    this.oneDeathPerPeople,
    this.oneTestPerPeople,
    this.activePerOneMillion,
    this.recoveredPerOneMillion,
    this.criticalPerOneMillion,
    this.affectedCountries,
  });

  factory WorldStateModel.fromJson(Map<String, dynamic> json) {
    return WorldStateModel(
      updated: json['updated'],
      cases: json['cases'],
      todayCases: json['todayCases'],
      deaths: json['deaths'],
      todayDeaths: json['todayDeaths'],
      recovered: json['recovered'],
      todayRecovered: json['todayRecovered'],
      active: json['active'],
      critical: json['critical'],
      casesPerOneMillion: json['casesPerOneMillion'],
      deathsPerOneMillion: json['deathsPerOneMillion'],
      tests: json['tests'],
      testsPerOneMillion: json['testsPerOneMillion'],
      population: json['population'],
      oneCasePerPeople: json['oneCasePerPeople'],
      oneDeathPerPeople: json['oneDeathPerPeople'],
      oneTestPerPeople: json['oneTestPerPeople'],
      activePerOneMillion: json['activePerOneMillion'],
      recoveredPerOneMillion: json['recoveredPerOneMillion'],
      criticalPerOneMillion: json['criticalPerOneMillion'],
      affectedCountries: json['affectedCountries'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'updated': updated,
      'cases': cases,
      'todayCases': todayCases,
      'deaths': deaths,
      'todayDeaths': todayDeaths,
      'recovered': recovered,
      'todayRecovered': todayRecovered,
      'active': active,
      'critical': critical,
      'casesPerOneMillion': casesPerOneMillion,
      'deathsPerOneMillion': deathsPerOneMillion,
      'tests': tests,
      'testsPerOneMillion': testsPerOneMillion,
      'population': population,
      'oneCasePerPeople': oneCasePerPeople,
      'oneDeathPerPeople': oneDeathPerPeople,
      'oneTestPerPeople': oneTestPerPeople,
      'activePerOneMillion': activePerOneMillion,
      'recoveredPerOneMillion': recoveredPerOneMillion,
      'criticalPerOneMillion': criticalPerOneMillion,
      'affectedCountries': affectedCountries,
    };
  }

  WorldStateModel copyWith({
    num? updated,
    num? cases,
    num? todayCases,
    num? deaths,
    num? todayDeaths,
    num? recovered,
    num? todayRecovered,
    num? active,
    num? critical,
    num? casesPerOneMillion,
    num? deathsPerOneMillion,
    num? tests,
    num? testsPerOneMillion,
    num? population,
    num? oneCasePerPeople,
    num? oneDeathPerPeople,
    num? oneTestPerPeople,
    num? activePerOneMillion,
    num? recoveredPerOneMillion,
    num? criticalPerOneMillion,
    num? affectedCountries,
  }) {
    return WorldStateModel(
      updated: updated ?? this.updated,
      cases: cases ?? this.cases,
      todayCases: todayCases ?? this.todayCases,
      deaths: deaths ?? this.deaths,
      todayDeaths: todayDeaths ?? this.todayDeaths,
      recovered: recovered ?? this.recovered,
      todayRecovered: todayRecovered ?? this.todayRecovered,
      active: active ?? this.active,
      critical: critical ?? this.critical,
      casesPerOneMillion: casesPerOneMillion ?? this.casesPerOneMillion,
      deathsPerOneMillion: deathsPerOneMillion ?? this.deathsPerOneMillion,
      tests: tests ?? this.tests,
      testsPerOneMillion: testsPerOneMillion ?? this.testsPerOneMillion,
      population: population ?? this.population,
      oneCasePerPeople: oneCasePerPeople ?? this.oneCasePerPeople,
      oneDeathPerPeople: oneDeathPerPeople ?? this.oneDeathPerPeople,
      oneTestPerPeople: oneTestPerPeople ?? this.oneTestPerPeople,
      activePerOneMillion: activePerOneMillion ?? this.activePerOneMillion,
      recoveredPerOneMillion: recoveredPerOneMillion ?? this.recoveredPerOneMillion,
      criticalPerOneMillion: criticalPerOneMillion ?? this.criticalPerOneMillion,
      affectedCountries: affectedCountries ?? this.affectedCountries,
    );
  }
}
