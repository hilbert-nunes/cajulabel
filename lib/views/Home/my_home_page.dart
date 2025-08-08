import 'dart:io';

import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({Key? key}) : super(key: key);

  final String printerName = "ELGIN_L42PRO_FULL";

  final String zplData = """
    ^XA^PW8000^LL5600^LRY

^CF0,70^FO180,50^FDAPARTAMENTO^FS
^FO10,10^GB774,130,130^FS

^CF0,70^FO340,180^FD002^FS

^FO10,270^GB774,3,3^FS^FO112,296^BCN,80,N,N,N,N^FD002 001 002 006 001 002^FS

^FO10,400^GB774,74,50^FS

^CF0,25^FO45,428^FDCIDADE^FS
^CF0,25^FO200,428^FDBAIRRO^FS
^CF0,25^FO372,428^FDRUA^FS
^CF0,25^FO520,428^FDPREDIO^FS
^CF0,25^FO680,428^FDNIVEL^FS

^FO158,474^GB3,70,3,B,0^FS
^FO310,474^GB3,70,3,B,0^FS
^FO470,474^GB3,70,3,B,0^FS
^FO630,474^GB3,70,3,B,0^FS

^CF0,35^FO56,498^FD002^FS
^CF0,35^FO215,498^FD001^FS
^CF0,35^FO370,498^FD002^FS
^CF0,35^FO530,498^FD006^FS
^CF0,35^FO688,498^FD001^FS

^FO7,7^GB780,540,3^FS^XZ
  """;

  Future<void> printOverTcpIp(
    String zplCommand,
    String printerIp,
    int port,
  ) async {
    try {
      // Establish a TCP connection to the printer
      final socket = await Socket.connect(printerIp, port);

      print('Connected to printer at $printerIp:$port');

      // Send the ZPL command to the printer
      socket.write(zplCommand);

      // Wait for the data to be sent
      await socket.flush();

      print('ZPL command sent successfully.');

      // Close the socket connection
      await socket.close();
      print('Connection closed.');
    } catch (e) {
      print('Error printing over TCP/IP: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center(
        child: InkWell(
          onTap: () => {printOverTcpIp(zplData, '172.16.20.145', 9100)},
          child: Container(
            color: Colors.black87,
            height: 80,
            width: 150,
            child: Center(
              child: Text('Print', style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ),
    );
  }
}
