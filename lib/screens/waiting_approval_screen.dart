import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class WaitingApprovalScreen extends StatefulWidget {
  final String roomID;
  const WaitingApprovalScreen({super.key, required this.roomID});

  @override
  State<WaitingApprovalScreen> createState() => _WaitingApprovalScreenState();
}

class _WaitingApprovalScreenState extends State<WaitingApprovalScreen> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      // listen to the waitingList of the room
      stream: FirebaseFirestore.instance
          .collection('rooms')
          .doc(widget.roomID) // use widget.roomID instead of roomID
          .collection('waitingList')
          .where('status', isEqualTo: 'waiting')
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          // if snapshot has no data
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        // get the list of waiting user
        final waitingUser = snapshot.data!.docs;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Color.fromRGBO(233, 233, 233, 0.4549019607843137),
            title: Text(
              'List of users waiting for approval',
              style: TextStyle(fontSize: 18),
            ),
          ),
          body: waitingUser.isEmpty
              ? Center(child: Text('No users are waiting'))
              : ListView(
                  children: waitingUser.map((doc) {
                    // convert doc into map for easy access
                    final data = doc.data() as Map<String, dynamic>;
                    return ListTile(
                      title: Text(data['name']),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // approval button
                          IconButton(
                            // update the document status of approval
                            onPressed: () {
                              doc.reference.update({"status": "approved"});
                            },
                            icon: Icon(Icons.check, color: Colors.green),
                          ),

                          // reject button
                          IconButton(
                            // update the document status to rejected
                            onPressed: () {
                              doc.reference.update({"status": "rejected"});
                            },
                            icon: Icon(
                              Icons.close,
                              color: Colors.red,
                            ), // corrected icon
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
        );
      },
    );
  }
}
