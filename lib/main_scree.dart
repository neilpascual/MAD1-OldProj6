import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';

class MainScreen extends StatefulWidget {
  MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Map<String, String>> contacts = [];

  void addContact(Map<String, String> contact) {
    setState(() {
      contacts.add(contact);
    });
  }

  void deleteContact(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Confirm Delete'),
        content: Text('Are you sure you want to delete this contact?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                contacts.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contacts Organizer'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              final newContact = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddContactScreen(),
                ),
              );
              if (newContact != null) addContact(newContact);
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: contacts.isEmpty
          ? Center(child: Text('No contacts yet'))
          : ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final contact = contacts[index];
                final initials =
                    "${contact['firstName']![0]}${contact['lastName']![0]}";
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(initials.toUpperCase()),
                    ),
                    title: Text(
                      "${contact['firstName']} ${contact['lastName']}",
                    ),
                    subtitle: Text(contact['phoneNumber']!),
                    trailing: IconButton(
                      onPressed: () => deleteContact(index),
                      icon: Icon(Icons.delete),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ContactDetailsScreen(contact: contact),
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

class AddContactScreen extends StatefulWidget {
  AddContactScreen({super.key});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final emailCtrl = TextEditingController();

  @override
  void dispose() {
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    phoneCtrl.dispose();
    addressCtrl.dispose();
    emailCtrl.dispose();
    super.dispose();
  }

  void addContact() {
    if (firstNameCtrl.text.isEmpty ||
        lastNameCtrl.text.isEmpty ||
        phoneCtrl.text.isEmpty ||
        addressCtrl.text.isEmpty ||
        emailCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('All fields must be filled out.'),
        ),
      );
      return;
    }

    final newContact = {
      'firstName': firstNameCtrl.text,
      'lastName': lastNameCtrl.text,
      'phoneNumber': phoneCtrl.text,
      'address': addressCtrl.text,
      'email': emailCtrl.text,
    };

    Navigator.pop(context, newContact);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Contact'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: firstNameCtrl,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text('First Name'),
                ),
              ),
              Gap(8),
              TextField(
                controller: lastNameCtrl,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text('Last Name'),
                ),
              ),
              Gap(8),
              TextField(
                controller: phoneCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text('Phone Number'),
                ),
              ),
              Gap(8),
              TextField(
                controller: addressCtrl,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text('Address'),
                ),
              ),
              Gap(8),
              TextField(
                controller: emailCtrl,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text('Email'),
                ),
              ),
              Gap(8),
              ElevatedButton(
                onPressed: addContact,
                child: Text('Add Contact'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ContactDetailsScreen extends StatelessWidget {
  final Map<String, String> contact;

  const ContactDetailsScreen({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contact Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: ${contact['firstName']} ${contact['lastName']}",
                style: TextStyle(fontSize: 18)),
            Gap(8),
            Text("Phone: ${contact['phoneNumber']}",
                style: TextStyle(fontSize: 18)),
            Gap(8),
            Text("Address: ${contact['address']}",
                style: TextStyle(fontSize: 18)),
            Gap(8),
            Text("Email: ${contact['email']}", style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
