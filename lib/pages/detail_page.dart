import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  DetailPage({super.key});

  final List<Map<String, dynamic>> spesialis = [
    {
      "nama": "Dokter Jantung",
      "icon": Icons.favorite,
      "warna": Colors.red,
      "deskripsi":
      "Dokter spesialis jantung menangani penyakit yang berhubungan dengan jantung dan pembuluh darah seperti hipertensi, gagal jantung, dan serangan jantung.",
    },
    {
      "nama": "Dokter Anak",
      "icon": Icons.child_care,
      "warna": Colors.orange,
      "deskripsi":
      "Dokter anak menangani kesehatan bayi, anak-anak, hingga remaja termasuk imunisasi, tumbuh kembang, dan penyakit anak.",
    },
    {
      "nama": "Dokter Gigi",
      "icon": Icons.medical_services,
      "warna": Colors.blue,
      "deskripsi":
      "Dokter gigi bertugas menangani kesehatan gigi dan mulut seperti gigi berlubang, karang gigi, dan perawatan gusi.",
    },
    {
      "nama": "Dokter Mata",
      "icon": Icons.remove_red_eye,
      "warna": Colors.green,
      "deskripsi":
      "Dokter mata menangani gangguan penglihatan dan penyakit mata seperti rabun jauh, katarak, dan infeksi mata.",
    },
    {
      "nama": "Dokter Paru",
      "icon": Icons.air,
      "warna": Colors.cyan,
      "deskripsi":
      "Dokter paru menangani penyakit pada sistem pernapasan seperti asma, bronkitis, TBC, dan pneumonia.",
    },
    {
      "nama": "Dokter Saraf",
      "icon": Icons.psychology,
      "warna": Colors.purple,
      "deskripsi":
      "Dokter saraf menangani gangguan pada sistem saraf seperti stroke, epilepsi, nyeri saraf, dan gangguan otak.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,

        title: const Text(
          "Detail Spesialis",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: spesialis.length,

        itemBuilder: (context, index) {
          final item = spesialis[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 18),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),

              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                )
              ],
            ),

            child: Padding(
              padding: const EdgeInsets.all(18),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ICON
                  Container(
                    width: 65,
                    height: 65,

                    decoration: BoxDecoration(
                      color: item['warna'].withOpacity(0.15),
                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: Icon(
                      item['icon'],
                      color: item['warna'],
                      size: 35,
                    ),
                  ),

                  const SizedBox(width: 16),

                  // CONTENT
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['nama'],
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          item['deskripsi'],
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Row(
                          children: const [
                            Icon(
                              Icons.local_hospital,
                              color: Colors.red,
                              size: 18,
                            ),

                            SizedBox(width: 6),

                            Text(
                              "Dokter Profesional",
                              style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}