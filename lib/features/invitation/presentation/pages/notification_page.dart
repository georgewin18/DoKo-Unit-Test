import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:app/core/utils/notifier_state.dart';
import 'package:app/features/invitation/presentation/manager/invitation_notifier.dart';
import 'package:app/features/invitation/presentation/widgets/invitation_item.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<InvitationNotifier>().fetchMyInvitations();
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    final double headerHeight = screenHeight * 0.1;
    final double horizontalPadding = screenWidth * 0.05;

    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        toolbarHeight: headerHeight,
        title: const Text(
          'Group Invitations',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF7B6EF2),
      ),
      body: Consumer<InvitationNotifier>(
        builder: (context, notifier, child) {
          if (notifier.state == NotifierState.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (notifier.state == NotifierState.error) {
            return Center(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                          'Please check your connection',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          )
                      ),
                      SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          context.read<InvitationNotifier>().fetchMyInvitations();
                        },
                        child: const Text('Refresh'),
                      ),
                    ]
                )
            );
          }
          if (notifier.invitations.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      'No invitation found',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      )
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<InvitationNotifier>().fetchMyInvitations();
                    },
                    child: const Text('Refresh'),
                  ),
                ],
              ),
            );
          }

          final invitations = notifier.invitations;

          return RefreshIndicator(
            onRefresh: () => notifier.fetchMyInvitations(),
            child: ListView.builder(
              itemCount: invitations.length,
              itemBuilder: (context, index) {
                final invitation = invitations[index];
                return Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding
                  ),
                  child: invitationItem(
                    invitation: invitation,
                    declineInvitation: () {
                      context.read<InvitationNotifier>().decline(invitation.invitationId);
                    },
                    acceptInvitation: () {
                      context.read<InvitationNotifier>().accept(invitation.invitationId);
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}