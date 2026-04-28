import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartsplit_groups/screens/payment_method_screen.dart';
import '../providers/group_provider.dart';
import '../models/group.dart';

enum SplitType { equal, custom }

class AddExpenseScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends ConsumerState<AddExpenseScreen> {
  GroupModel? _selectedGroup;
  String? _category;

  final _amountController = TextEditingController();

  SplitType _splitType = SplitType.equal;

  Map<String, TextEditingController> _customSplit = {};

  void _initCustomSplit(GroupModel group) {
    _customSplit = {
      for (var m in group.members) m.id: TextEditingController()
    };
  }

  double _getTotalCustom() {
    double total = 0;
    for (var c in _customSplit.values) {
      total += double.tryParse(c.text) ?? 0;
    }
    return total;
  }

  void _saveExpense() {
    

    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>const PaymentScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final groups = ref.watch(groupsProvider);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: Text("Add Expense")),
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height * 0.85,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// GROUP SELECT
                  DropdownButtonFormField<GroupModel>(
                    value: _selectedGroup,
                    hint: Text("Select Group"),
                    items: groups.map((g) {
                      return DropdownMenuItem(
                        value: g,
                        child: Text(g.name),
                      );
                    }).toList(),
                    onChanged: (g) {
                      setState(() {
                        _selectedGroup = g;
                        if (g != null) _initCustomSplit(g);
                      });
                    },
                  ),

                  SizedBox(height: 12),

                  /// CATEGORY
                  DropdownButtonFormField<String>(
                    value: _category,
                    hint: Text("Expense Category"),
                    items: [
                      "Food",
                      "Travel",
                      "Rent",
                      "Shopping",
                      "Bills",
                      "Other"
                    ].map((c) {
                      return DropdownMenuItem(
                        value: c,
                        child: Text(c),
                      );
                    }).toList(),
                    onChanged: (v) => setState(() => _category = v),
                  ),

                  SizedBox(height: 12),

                  /// AMOUNT
                  TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Total Amount",
                      prefixText: "Rs ",
                    ),
                  ),

                  SizedBox(height: 12),

                  /// SPLIT TYPE
                  RadioListTile(
                    title: Text("Equal Split"),
                    value: SplitType.equal,
                    groupValue: _splitType,
                    onChanged: (v) => setState(() => _splitType = v!),
                  ),

                  RadioListTile(
                    title: Text("Custom Split"),
                    value: SplitType.custom,
                    groupValue: _splitType,
                    onChanged: (v) => setState(() => _splitType = v!),
                  ),

                  SizedBox(height: 10),

                  /// CUSTOM SPLIT SECTION
                  if (_splitType == SplitType.custom &&
                      _selectedGroup != null)
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Split Amount Per Member",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),

                          SizedBox(height: 10),

                          ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: _selectedGroup!.members.length,
                            itemBuilder: (context, i) {
                              final m = _selectedGroup!.members[i];

                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 6),
                                child: Row(
                                  children: [
                                    Expanded(child: Text(m.name)),
                                    SizedBox(
                                      width: 120,
                                      child: TextField(
                                        controller: _customSplit[m.id],
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          hintText: "Rs",
                                        ),
                                        onChanged: (_) => setState(() {}),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),

                          SizedBox(height: 10),

                          Text(
                            "Total: Rs ${_getTotalCustom()}",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),

                  SizedBox(height: 20),

                  /// SAVE BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: (_selectedGroup == null ||
                          _amountController.text.isEmpty)
                          ? null
                          : _saveExpense,
                      child: Text("Pay Now"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}