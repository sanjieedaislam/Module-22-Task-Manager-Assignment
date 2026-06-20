// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'expense_model.dart';
import 'db_helper.dart';

void main() {
  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense Tracker',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Expense> _expenses = [];

  @override
  void initState() {
    super.initState();
    _loadExpenses();
  }

  void _loadExpenses() async {
    final data = await DbHelper.getExpenses();
    setState(() {
      _expenses = data;
    });
  }

  void _openExpenseForm({Expense? expense}) {
    final isEditing = expense != null;
    final formKey = GlobalKey<FormState>();

    String title = isEditing ? expense.title : '';
    double amount = isEditing ? expense.amount : 0.0;
    String category = isEditing ? expense.category : 'Food';
    DateTime selectedDate = isEditing ? expense.date : DateTime.now();
    String description = isEditing ? expense.description : '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                top: 20,
                left: 20,
                right: 20,
              ),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isEditing ? "Edit Expense" : "Add Expense",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextFormField(
                        initialValue: title,
                        decoration: const InputDecoration(
                          labelText: 'Expense Title',
                        ),
                        validator: (v) => v!.isEmpty ? 'Enter title' : null,
                        onSaved: (v) => title = v!,
                      ),
                      TextFormField(
                        initialValue: isEditing ? amount.toString() : '',
                        decoration: const InputDecoration(labelText: 'Amount'),
                        keyboardType: TextInputType.number,
                        validator: (v) =>
                            (v!.isEmpty || double.tryParse(v) == null)
                            ? 'Enter valid amount'
                            : null,
                        onSaved: (v) => amount = double.parse(v!),
                      ),
                      DropdownButtonFormField<String>(
                        value: category,
                        items:
                            [
                                  'Food',
                                  'Transport',
                                  'Bills',
                                  'Entertainment',
                                  'Others',
                                ]
                                .map(
                                  (c) => DropdownMenuItem(
                                    value: c,
                                    child: Text(c),
                                  ),
                                )
                                .toList(),
                        onChanged: (v) => setModalState(() => category = v!),
                        decoration: const InputDecoration(
                          labelText: 'Category',
                        ),
                      ),
                      TextFormField(
                        initialValue: description,
                        decoration: const InputDecoration(
                          labelText: 'Note/Description',
                        ),
                        onSaved: (v) => description = v ?? '',
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Date: ${DateFormat('dd-MM-yyyy').format(selectedDate)}",
                          ),
                          TextButton(
                            onPressed: () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: selectedDate,
                                firstDate: DateTime(2020),
                                lastDate: DateTime(2030),
                              );
                              if (picked != null) {
                                setModalState(() => selectedDate = picked);
                              }
                            },
                            child: const Text("Choose Date"),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            formKey.currentState!.save();
                            if (isEditing) {
                              final index = _expenses.indexWhere(
                                (e) => e.id == expense.id,
                              );
                              _expenses[index] = Expense(
                                id: expense.id,
                                title: title,
                                amount: amount,
                                category: category,
                                date: selectedDate,
                                description: description,
                              );
                            } else {
                              _expenses.add(
                                Expense(
                                  id: DateTime.now().toString(),
                                  title: title,
                                  amount: amount,
                                  category: category,
                                  date: selectedDate,
                                  description: description,
                                ),
                              );
                            }
                            DbHelper.saveExpenses(_expenses);
                            _loadExpenses();
                            Navigator.pop(context);
                          }
                        },
                        child: Text(isEditing ? "Update" : "Add"),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _deleteExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
    DbHelper.saveExpenses(_expenses);
    _loadExpenses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker App'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: _expenses.isEmpty
          ? const Center(child: Text('No expenses added yet!'))
          : ListView.builder(
              itemCount: _expenses.length,
              itemBuilder: (ctx, index) {
                final exp = _expenses[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.teal,
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: FittedBox(
                          child: Text(
                            '\$${exp.amount.toStringAsFixed(1)}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    title: Text(
                      exp.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "${exp.category} | ${DateFormat('dd MMM yyyy').format(exp.date)}\n${exp.description}",
                    ),
                    isThreeLine: true,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _openExpenseForm(expense: exp),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteExpense(exp.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openExpenseForm(),
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
