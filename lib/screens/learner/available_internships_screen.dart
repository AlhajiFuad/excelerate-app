import 'package:flutter/material.dart';

import '../../data/dummy_internships.dart';
import '/theme/app_colors.dart';
import '../../widgets/admin_page_header.dart';
import '../../widgets/internship_card.dart';
import 'internship_details_screen.dart';


class AvailableInternshipsScreen extends StatelessWidget {

  const AvailableInternshipsScreen({
    super.key,
  });


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: ListView(

          padding: const EdgeInsets.fromLTRB(
            20,
            16,
            20,
            28,
          ),


          children: [


            AdminPageHeader(

              title: 'Excelerate',

              subtitle: 'Available Internships',

              onAvatarTap: () {},

            ),



            const SizedBox(height: 24),



            for (final internship in dummyInternships)


              Padding(

                padding: const EdgeInsets.only(
                  bottom: 16,
                ),



                child: InternshipCard(

                  title: internship.title,

                  role: internship.role,


                  onTap: () {


                    Navigator.push(

                      context,


                      MaterialPageRoute(

                        builder: (context) =>

                            InternshipDetailsScreen(

                              internship: internship,

                            ),

                      ),

                    );


                  },

                ),

              ),

          ],

        ),

      ),


      backgroundColor: AppColors.background,

    );

  }

}