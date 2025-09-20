import 'package:app/db/focus_timer_db_helper.dart';
import 'package:app/models/focus_timer_model.dart';
import 'package:flutter/material.dart';
import 'package:app/components/focus_timer_card.dart';
import 'package:app/pages/add_focus_mode.dart';
import 'package:app/components/delete_confirmation_dialog.dart';
import 'package:app/pages/edit_focus_mode.dart';

class FocusModePage extends StatefulWidget {
  const FocusModePage({super.key});

  @override
  State<FocusModePage> createState() => _FocusModePageState();
}

class _FocusModePageState extends State<FocusModePage> {
  List<FocusTimer> focusTimers = [];
  List<FocusTimer> displayedTimers = [];

  bool selectionMode = false;
  final Set<int> selectedIds = {};

  void initState() {
    super.initState();
    initFocusTimer();
  }

  void initFocusTimer() async {
    focusTimers = await FocusTimerDbHelper.getFocusTimer(orderBy: 'id ASC');
    setState(() {
      displayedTimers = focusTimers;
    });
  }

  void _enterSelection(FocusTimer t) {
    setState(() {
      selectionMode = true;
      selectedIds.add(t.id!);
    });
  }

  void _toggleSelect(FocusTimer t) {
    setState(() {
      if (selectedIds.contains(t.id)) {
        selectedIds.remove(t.id);
        if (selectedIds.isEmpty) selectionMode = false;
      } else {
        selectedIds.add(t.id!);
      }
    });
  }

  void _clearSelection() {
    setState(() {
      selectionMode = false;
      selectedIds.clear();
    });
  }

  Future<void> _confirmBulkDelete() async {
    if (selectedIds.isEmpty) return;
    final ok = await showDialog<bool>(
      context: context,
      builder:
          (_) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            content: const Text(
              'Delete selected focus mode(s)?',
              textAlign: TextAlign.center,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7B6EF2),
                ),
                child: const Text('Delete'),
              ),
            ],
          ),
    );

    if (ok == true) {
      for (final id in selectedIds.toList()) {
        await FocusTimerDbHelper.deleteFocusTimer(id); 
      }
      _clearSelection();
      initFocusTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Color(0xFF7B6EF2),
        elevation: 0,
        centerTitle: true,
        title: Text(
          selectionMode ? '${selectedIds.length} selected' : 'Focus Mode',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        leading:
            selectionMode
                ? IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: _clearSelection,
                )
                : null,
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child:
                displayedTimers.isEmpty
                    ? Center(
                      child: Text(
                        'Focus mode is still empty. Add a focus mode to set your time.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey[600], fontSize: 18),
                      ),
                    )
                    : ListView.builder(
                      itemCount: displayedTimers.length,
                      itemBuilder: (context, index) {
                        final timer = displayedTimers[index];
                        final checked = selectedIds.contains(timer.id);

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: GestureDetector(
                            onLongPress:
                                () => _enterSelection(
                                  timer,
                                ), 
                            onTap: () {
                              if (selectionMode) {
                                _toggleSelect(
                                  timer,
                                ); 
                              } else {
                              }
                            },
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 150),
                                  child:
                                      selectionMode
                                          ? Padding(
                                            key: const ValueKey('cb'),
                                            padding: const EdgeInsets.only(
                                              right: 8,
                                              top: 6,
                                            ),
                                            child: Checkbox(
                                              value: checked,
                                              activeColor: const Color(
                                                0xFF7B6EF2,
                                              ),
                                              onChanged:
                                                  (_) => _toggleSelect(timer),
                                            ),
                                          )
                                          : const SizedBox(
                                            width: 0,
                                            key: ValueKey('empty'),
                                          ),
                                ),
                                Expanded(
                                  child: Stack(
                                    children: [
                                      FocusModeCard(
                                        title: timer.name,
                                        focusTimeValue:
                                            timer.formattedFocusTimeValue,
                                        breakTimeValue:
                                            timer.formattedBreakTimeValue,
                                        sectionValue:
                                            timer.formattedSectionTimeValue,
                                      ),
                                      if (!selectionMode)
                                        Positioned(
                                          top: 8,
                                          right: 8,
                                          child: PopupMenuButton<String>(
                                            onSelected: (value) async {
                                              if (value == 'edit') {
                                                final result =
                                                    await Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder:
                                                            (_) =>
                                                                EditFocusForm(
                                                                  timer: timer,
                                                                ),
                                                      ),
                                                    );
                                                if (result == true)
                                                  initFocusTimer();
                                              } else if (value == 'delete') {
                                                final result =
                                                    await showDeleteConfirmationDialog(
                                                      context,
                                                      itemName: timer.name,
                                                      noun: 'focus timer',
                                                    );
                                                if (result == true)
                                                  await FocusTimerDbHelper.deleteFocusTimer(timer.id);
                                                  initFocusTimer();
                                              }
                                            },
                                            itemBuilder:
                                                (context) => const [
                                                  PopupMenuItem(
                                                    value: 'edit',
                                                    child: Text('Edit'),
                                                  ),
                                                  PopupMenuItem(
                                                    value: 'delete',
                                                    child: Text('Delete'),
                                                  ),
                                                ],
                                            icon: const Icon(
                                              Icons.more_vert,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
          ),

          Align(
            alignment:
                selectionMode ? Alignment.bottomCenter : Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).size.height * 0.14,
                right:
                    selectionMode
                        ? 0.0
                        : 20.0, 
              ),
              child:
                  selectionMode
                      ? SafeArea(
                        top: false,
                        child: SizedBox(
                          width: double.infinity,
                          child: TextButton.icon(
                            onPressed:
                                selectedIds.isEmpty ? null : _confirmBulkDelete,
                            icon: Icon(
                              Icons.delete_outline,
                              color: Colors.grey
                            ),
                            label: Text(
                              'Delete',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: const RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.zero,
                              ),
                              backgroundColor: Color(0xFFFAFAFA),
                            ),
                          ),
                        ),
                      )
                      : FloatingActionButton(
                        onPressed: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FocusForm(),
                            ),
                          );
                          if (result == true) {
                            initFocusTimer();
                          }
                        },
                        backgroundColor: const Color(0xFF7B6EF2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
            ),
          ),
        ],
      ),
    );
  }
}
