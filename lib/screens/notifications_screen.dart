import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/app_text.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme=Theme.of(context).colorScheme;
    return Scaffold(appBar:AppBar(title:Text(appText(ref,'notifications'))),body:ListView(padding:const EdgeInsets.all(14),children:[
      Container(padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:scheme.surfaceContainerHighest,borderRadius:BorderRadius.circular(9)),child:Row(children:[const Icon(Icons.notifications_off_outlined),const SizedBox(width:10),const Expanded(child:Text('Notifications are disabled. Turn on notifications in your device settings.',style:TextStyle(fontSize:12)))])),
      const SizedBox(height:28),Center(child:Column(children:[Icon(Icons.notifications_none,size:58,color:scheme.onSurfaceVariant),const SizedBox(height:10),Text('You have been logged in on a new device.',style:TextStyle(color:scheme.onSurfaceVariant)),const SizedBox(height:5),Text('27 minutes ago',style:TextStyle(fontSize:11,color:scheme.onSurfaceVariant))]))
    ]));
  }
}
