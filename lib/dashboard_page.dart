// dashboard page
import 'package:flutter/material.dart';
import 'package:glossy/glossy.dart';
import 'package:ubittracker/main_layout.dart';
import 'habit_page.dart';
import 'habit_detail_page.dart';
import 'utils/helpers.dart';

class DashboardPage extends StatelessWidget {
  final List<Habit> habits;
  final HabitCallBack onhabitToggled;
  const DashboardPage(
      {super.key, required this.habits, required this.onhabitToggled});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final TextStyle sectionTitleStyle = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color:
          theme.colorScheme.onSurface, // Warna diubah jadi putih agar kontras
    );
    final width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Center(
            child: Container(
          constraints: const BoxConstraints(maxWidth: 750),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GlossyContainer(
                height: 210,
                width: width,
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Aktivitas hari ini",
                        style: sectionTitleStyle,
                      ),
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          itemCount: habits.length,
                          itemBuilder: (context, index) {
                            final habit = habits[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 12.0),
                              child: buildActivityCard(
                                  context: context,
                                  habit: habit,
                                  onhabitToggled: onhabitToggled),
                            );
                          },
                          scrollDirection: Axis.horizontal,
                        ),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              GlossyContainer(
                  height: 180,
                  width: width,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      "Grafik Progres Mingguan",
                      style: sectionTitleStyle,
                    ),
                  )),
              const SizedBox(
                height: 24,
              ),
              GlossyContainer(
                  height: 180,
                  width: width,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      "Kutipan Harian",
                      style: sectionTitleStyle,
                    ),
                  )),
            ],
          ),
        )));
  }
}

Widget buildActivityCard(
    {required BuildContext context,
    required Habit habit,
    required HabitCallBack onhabitToggled}) {
  final theme = Theme.of(context);

  return SizedBox(
    width: 140,
    child: Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => HabitDetailPage(
                      habit: habit, onhabitToggled: onhabitToggled)));
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                getImageUrlForHabit(habit.title),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.image_not_supported,
                    color: theme.disabledColor,
                  );
                },
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.39),
                ),
              ),
              Center(
                child: Text(
                  habit.title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
        ),
      ),
    ),
  );
}


// template data json untuk kutipan harian
// {
//   "motivasi": [
//     {
//       "id": 1,
//       "kalimat": "Kegagalan bukanlah akhir, melainkan awal dari pembelajaran yang berharga."
//     },
//     {
//       "id": 2,
//       "kalimat": "Percayalah pada potensi diri Anda yang luar biasa dan tak terbatas."
//     },
//     {
//       "id": 3,
//       "kalimat": "Setiap hari adalah kesempatan baru untuk menjadi lebih baik dari kemarin."
//     },
//     {
//       "id": 4,
//       "kalimat": "Langkah kecil yang konsisten akan membawa Anda menuju kesuksesan besar."
//     },
//     {
//       "id": 5,
//       "kalimat": "Jangan pernah menyerah pada impian yang telah Anda perjuangkan sejak lama."
//     },
//     {
//       "id": 6,
//       "kalimat": "Keberanian sejati adalah mengambil langkah pertama meskipun merasa takut."
//     },
//     {
//       "id": 7,
//       "kalimat": "Fokuskan energi Anda pada solusi, bukan pada masalah yang dihadapi."
//     },
//     {
//       "id": 8,
//       "kalimat": "Sukses adalah gabungan dari kerja keras, ketekunan, dan dedikasi penuh."
//     },
//     {
//       "id": 9,
//       "kalimat": "Jadikan hari ini luar biasa dengan mengambil tindakan nyata dan berani."
//     },
//     {
//       "id": 10,
//       "kalimat": "Kembangkan pola pikir positif untuk menarik hal-hal baik dalam hidup Anda."
//     },
//     {
//       "id": 11,
//       "kalimat": "Tantangan adalah kesempatan emas untuk membuktikan kemampuan diri sendiri."
//     },
//     {
//       "id": 12,
//       "kalimat": "Hargai proses perjalanan Anda, nikmati setiap momen pertumbuhan berharga."
//     },
//     {
//       "id": 13,
//       "kalimat": "Masa depan cerah menanti mereka yang siap bekerja keras setiap saat."
//     },
//     {
//       "id": 14,
//       "kalimat": "Inspirasi terbaik datang dari dalam diri Anda sendiri, gali terus itu."
//     },
//     {
//       "id": 15,
//       "kalimat": "Jangan bandingkan diri dengan orang lain, fokuslah pada kemajuan pribadi Anda."
//     },
//     {
//       "id": 16,
//       "kalimat": "Disiplin diri adalah kunci utama membuka pintu menuju kesuksesan abadi."
//     },
//     {
//       "id": 17,
//       "kalimat": "Setiap usaha yang Anda lakukan pasti akan membuahkan hasil indah."
//     },
//     {
//       "id": 18,
//       "kalimat": "Teruslah belajar, karena ilmu adalah investasi terbaik sepanjang masa."
//     },
//     {
//       "id": 19,
//       "kalimat": "Jadikan rasa syukur sebagai kebiasaan harian Anda yang menguatkan jiwa."
//     },
//     {
//       "id": 20,
//       "kalimat": "Orang sukses melihat peluang di balik setiap kesulitan yang datang."
//     },
//     {
//       "id": 21,
//       "kalimat": "Kesabaran adalah kekuatan yang akan membawa Anda melewati badai kehidupan."
//     },
//     {
//       "id": 22,
//       "kalimat": "Ciptakan perubahan positif di lingkungan sekitar Anda, mulailah sekarang."
//     },
//     {
//       "id": 23,
//       "kalimat": "Waktu terbaik untuk menanam pohon adalah sepuluh tahun yang lalu."
//     },
//     {
//       "id": 24,
//       "kalimat": "Lakukan apa yang Anda cintai, dan sukses akan mengikuti dengan sendirinya."
//     },
//     {
//       "id": 25,
//       "kalimat": "Miliki visi yang jelas dan berani untuk masa depan gemilang Anda."
//     },
//     {
//       "id": 26,
//       "kalimat": "Tumbuhkan ketahanan mental agar tidak mudah goyah oleh kritik negatif."
//     },
//     {
//       "id": 27,
//       "kalimat": "Pikirkan hal-hal yang baik dan hal baik akan terjadi dalam hidupmu."
//     },
//     {
//       "id": 28,
//       "kalimat": "Hari ini adalah kesempatan emas untuk memperbaiki kesalahan kemarin dulu."
//     },
//     {
//       "id": 29,
//       "kalimat": "Kekuatan mental Anda jauh lebih besar dari semua masalah di dunia ini."
//     },
//     {
//       "id": 30,
//       "kalimat": "Berikan yang terbaik hari ini, dan hasil terbaik akan menyertai Anda."
//     },
//     {
//       "id": 31,
//       "kalimat": "Mimpi besar membutuhkan tindakan besar yang konsisten dan terarah."
//     },
//     {
//       "id": 32,
//       "kalimat": "Jangan biarkan ketakutan menghalangi Anda mencapai potensi maksimal."
//     },
//     {
//       "id": 33,
//       "kalimat": "Manfaatkan waktu Anda dengan bijak untuk hal-hal yang benar-benar penting."
//     },
//     {
//       "id": 34,
//       "kalimat": "Orang yang sukses tidak pernah berhenti mencoba sampai berhasil sempurna."
//     },
//     {
//       "id": 35,
//       "kalimat": "Kemauan yang kuat akan selalu menemukan jalan keluar dari kebuntuan."
//     },
//     {
//       "id": 36,
//       "kalimat": "Jadilah pribadi yang berani mengambil risiko untuk impian besar Anda."
//     },
//     {
//       "id": 37,
//       "kalimat": "Setiap kesulitan membawa benih-benih manfaat yang sama besarnya."
//     },
//     {
//       "id": 38,
//       "kalimat": "Rayakan setiap kemajuan kecil yang Anda capai di sepanjang perjalanan."
//     },
//     {
//       "id": 39,
//       "kalimat": "Tujuan tanpa rencana hanyalah sebuah harapan yang tidak pasti terwujud."
//     },
//     {
//       "id": 40,
//       "kalimat": "Jaga semangat Anda tetap menyala meskipun jalanan terasa sangat sulit."
//     },
//     {
//       "id": 41,
//       "kalimat": "Temukan kebahagiaan sejati dalam proses menciptakan kehidupan terbaik Anda."
//     },
//     {
//       "id": 42,
//       "kalimat": "Selalu ingat mengapa Anda memulai perjuangan ini sejak awal dulu."
//     },
//     {
//       "id": 43,
//       "kalimat": "Bekerja keras dalam diam, biarkan kesuksesan Anda menjadi kebisingan yang meriah."
//     },
//     {
//       "id": 44,
//       "kalimat": "Sikap positif adalah keputusan yang harus Anda ambil setiap pagi selalu."
//     },
//     {
//       "id": 45,
//       "kalimat": "Jangan pernah berhenti berjuang demi kehidupan yang pantas Anda dapatkan."
//     },
//     {
//       "id": 46,
//       "kalimat": "Bersyukurlah untuk apa yang Anda miliki saat ini juga seutuhnya."
//     },
//     {
//       "id": 47,
//       "kalimat": "Kreativitas adalah kecerdasan yang sedang bersenang-senang menjelajah dunia baru."
//     },
//     {
//       "id": 48,
//       "kalimat": "Lakukan hal-hal yang tidak nyaman hari ini, agar besok Anda nyaman."
//     },
//     {
//       "id": 49,
//       "kalimat": "Kemarin adalah sejarah, besok adalah misteri, hari ini adalah hadiah indah."
//     },
//     {
//       "id": 50,
//       "kalimat": "Bangunlah setiap hari dengan tekad kuat untuk membuat perbedaan besar."
//     }
//   ]
// }