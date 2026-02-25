import 'package:flutter/material.dart';
import '../db/db_helper.dart';
import '../models/contact_model.dart';

class ContactProvider extends ChangeNotifier {
  final DBHelper _dbHelper = DBHelper();
  List<Contact> _contacts = [];
  int currentIndex = 0;

  void setCurrentIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }

  List<Contact> get contacts => _contacts;
  List<Contact> get favorites => _contacts.where((c) => c.isFavorite).toList();

  Future loadContacts() async {
    _contacts = await _dbHelper.getContacts();
    notifyListeners();
  }

  Future addContact(Contact contact) async {
    await _dbHelper.insert(contact);
    await loadContacts();
  }

  Future updateContact(Contact contact) async {
    await _dbHelper.update(contact);
    await loadContacts();
  }

  Future deleteContact(int id) async {
    await _dbHelper.delete(id);
    await loadContacts();
  }

  Future toggleFavorite(Contact contact) async {
    contact.isFavorite = !contact.isFavorite;
    await updateContact(contact);
  }
}