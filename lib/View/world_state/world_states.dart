import 'package:covid_tracker_app/Model/WorldStateModel.dart';
import 'package:covid_tracker_app/Utilities/states_services.dart';
import 'package:covid_tracker_app/View/countriesList/countries_List.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pie_chart/pie_chart.dart';
class WorldStatesScreen extends StatefulWidget {
  const WorldStatesScreen({super.key});

  @override
  State<WorldStatesScreen> createState() => _WorldStatesScreenState();
}

class _WorldStatesScreenState extends State<WorldStatesScreen> with TickerProviderStateMixin{
  late final AnimationController _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this)..repeat();

  @override


  void dispose(){
    super.dispose();
    _controller.dispose();
  }

  final colorList = <Color> [
    const Color(0xff4285F4),
  const Color(0xff1aa260),
    const Color(0xffde5246),
  ];
  @override
  Widget build(BuildContext context) {
    StateServices stateServices = StateServices();

    return Scaffold(
      body: SafeArea(child: Padding(padding: const EdgeInsets.all(15.0),
      child: Column(
        children: [
          SizedBox(height : MediaQuery.of(context).size.height*.01,),
          FutureBuilder(
            future: stateServices.fetchWorldStatesRecords(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return Expanded(
                  flex: 1,
                  child: SpinKitFadingCircle(
                    color: Colors.white,
                    size: 50.0,
                    controller: _controller,
                  ),
                );
              }
              else if (snapshot.hasError) {
                return Center(
                  child: Text(snapshot.error.toString()),
                );
              }
              else if (snapshot.hasData) {
                return Column(
                  children: [
                    PieChart(
                      dataMap: {
                        "Total ": double.parse(snapshot.data!.cases!.toString()),
                        "Recovered": double.parse(snapshot.data!.recovered!.toString()),
                        "Deaths" : double.parse(snapshot.data!.deaths!.toString()),

                      },
                      chartValuesOptions: const ChartValuesOptions(
                        showChartValuesInPercentage: true,
                      ),
                      chartRadius: MediaQuery.of(context).size.width/3.2,
                      legendOptions: const LegendOptions(
                        legendPosition: LegendPosition.left,
                      ),
                      animationDuration: const Duration(milliseconds: 1200),
                      chartType: ChartType.ring,
                      colorList: colorList,

                    ),
                    Padding(
                      padding:  EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height*.06),
                      child: Card(
                        child: Column(
                          children: [
                            ReusableRow(title: 'Total', value: snapshot.data!.cases.toString(),),
                            ReusableRow(title: 'Deaths', value: snapshot.data!.deaths.toString(),),
                            ReusableRow(title: 'Recovered', value: snapshot.data!.recovered.toString(),),
                            ReusableRow(title: 'Active', value: snapshot.data!.active.toString(),),
                            ReusableRow(title: 'Critical', value: snapshot.data!.critical.toString(),),
                            ReusableRow(title: 'Today Deaths', value: snapshot.data!.todayDeaths.toString(),),
                            ReusableRow(title: 'Today Recovered', value: snapshot.data!.todayRecovered.toString(),),
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>CountriesList()));
                        // TODO: Add your onTap logic here
                      },
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(23),
                          color: const Color(0xff1aa260),
                        ),
                        child: const Center(
                          child: Text(
                            "Track Countries",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    )

                  ],
                );
              }
              else {
                return const Center(
                  child: Text('No Data Found'),
                );
              }
            },
          ),

 // PieChart(
 //   dataMap: {
 //   "Total ": 20,
 //   "Recovered": 15,
 //   "Deaths" : 10,
 //
 // },
 //   chartRadius: MediaQuery.of(context).size.width/3.2,
 //   legendOptions: const LegendOptions(
 //     legendPosition: LegendPosition.left,
 //   ),
 //   animationDuration: const Duration(milliseconds: 1200),
 //   chartType: ChartType.ring,
 //   colorList: colorList,
 //
 // ),
 //          Padding(
 //            padding:  EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height*.06),
 //            child: Card(
 //              child: Column(
 //                children: [
 //                  ReusableRow(title: 'Total', value: '200',),
 //                  ReusableRow(title: 'Total', value: '200'),
 //                  ReusableRow(title: 'Total', value: '200'),
 //                  ReusableRow(title: 'Total', value: '200'),
 //                ],
 //              ),
 //            ),
 //          ),
 //          Container(
 //            height: 50,
 //            decoration: BoxDecoration(
 //              borderRadius: BorderRadius.circular(23),
 //              color: Color(0xff1aa260),
 //            ),
 //            child: Center(
 //              child: Text("Track Countries"),
 //            ),
 //            ),
        ],
      ),
      )),
    );
  }
}

mixin snapshot {
}


class ReusableRow extends StatelessWidget {
  final String title;
  final String value;

  const ReusableRow({
    Key? key,
    required this.title,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 5),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title),
              Text(value)
            ],
          ),
          SizedBox(height: 5,),
          Divider(),
        ],
      ),
    );
  }
}





