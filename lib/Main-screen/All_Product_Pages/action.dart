import 'package:final_project/DetailsPages/sales_page.dart';
import 'package:final_project/Models/Utlis.dart';
import 'package:final_project/Providers/prov_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ActionResponsive extends StatelessWidget {
  const ActionResponsive({super.key});

  @override
  Widget build(BuildContext context) {
    DeviceType device = Utils.getDeviceType(context);
    IconData iconDevice = Utils.deviceTypes[device]!.icon;

    final themeProvider = Provider.of<ThemeProvider>(context);

    // Mobile → أيقونة واحدة فقط
    if (device == DeviceType.mobile) {
      return IconButton(
        icon: const Icon(Icons.menu, color: Colors.white),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => SalesPage()),
                        );
                      },
                      icon: Icon(
                        Icons.shopping_cart,
                        color: Colors.amber,
                        size: 5,
                      ),
                    ),
                    // Toggle theme
                    ListTile(
                      leading: Icon(
                        themeProvider.isSelected
                            ? Icons.wb_sunny
                            : Icons.nightlight_round_sharp,
                        color: themeProvider.isSelected
                            ? Colors.amber
                            : Colors.black,
                      ),
                      title: const Text("Toggle Theme"),
                      onTap: () {
                        themeProvider.toggleTheme();
                        Navigator.pop(context);
                      },
                    ),
                    const SizedBox(height: 8),

                    // Color picker
                    const Text("Seed Color"),
                    Wrap(
                      spacing: 8,
                      children: [
                        _colorChip('Purple', Colors.deepPurple, context),
                        _colorChip('Black', Colors.black, context),
                        _colorChip('Indigo', Colors.indigo, context),
                        _colorChip('Blue', Colors.blue, context),
                        _colorChip('Teal', Colors.teal, context),
                        _colorChip('Green', Colors.green, context),
                        _colorChip('Orange', Colors.orange, context),
                        _colorChip('Pink', Colors.pink, context),
                      ],
                    ),

                    const SizedBox(height: 8),
                    // Device icon
                    Row(
                      children: [
                        const Text("Device: "),
                        Icon(
                          iconDevice,
                          color: themeProvider.isSelected
                              ? Colors.white
                              : Colors.black,
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      );
    }

    // Tablet / Desktop → Row كامل
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => SalesPage()));
            },
            icon: Icon(Icons.shopping_cart, color: Colors.amber, size: 36),
          ),
          // Toggle theme
          IconButton(
            icon: Icon(
              themeProvider.isSelected
                  ? Icons.wb_sunny
                  : Icons.nightlight_round_sharp,
              color: themeProvider.isSelected ? Colors.amber : Colors.black,
            ),
            onPressed: () => themeProvider.toggleTheme(),
          ),

          const SizedBox(width: 2),

          // PopupMenu for colors
          PopupMenuButton<Color>(
            icon: Icon(
              Icons.water_drop_rounded,
              color: themeProvider.seedColor,
            ),
            onSelected: (color) => themeProvider.changeSeedColor(color),
            itemBuilder: (context) => [
              _popupItem('Purple', Colors.deepPurple),
              _popupItem('Black', Colors.black),
              _popupItem('Indigo', Colors.indigo),
              _popupItem('Blue', Colors.blue),
              _popupItem('Teal', Colors.teal),
              _popupItem('Green', Colors.green),
              _popupItem('Orange', Colors.orange),
              _popupItem('Pink', Colors.pink),
            ],
          ),

          const SizedBox(width: 2),

          // Device icon
          Icon(iconDevice),
        ],
      ),
    );
  }

  // PopupMenuItem helper
  PopupMenuItem<Color> _popupItem(String name, Color color) {
    return PopupMenuItem<Color>(
      value: color,
      child: Row(
        children: [
          CircleAvatar(backgroundColor: color, radius: 10),
          const SizedBox(width: 8),
          Text(name),
        ],
      ),
    );
  }

  // Mobile BottomSheet color chip helper
  Widget _colorChip(String name, Color color, BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    return InkWell(
      onTap: () {
        themeProvider.changeSeedColor(color);
        Navigator.pop(context);
      },
      child: Chip(
        label: Text(name, style: const TextStyle(color: Colors.white)),
        backgroundColor: color,
      ),
    );
  }
}
