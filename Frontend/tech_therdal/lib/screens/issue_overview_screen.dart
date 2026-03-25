import 'package:flutter/material.dart';
import '../models/issue_model.dart';
import '../services/issue_service.dart';

class IssueOverviewScreen extends StatefulWidget {
  final String politicianArea;

  const IssueOverviewScreen({
    super.key,
    required this.politicianArea,
  });

  @override
  State<IssueOverviewScreen> createState() => _IssueOverviewScreenState();
}

class _IssueOverviewScreenState extends State<IssueOverviewScreen>
    with SingleTickerProviderStateMixin {

  late TabController _tabController;
  List<IssueModel> issues = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadIssues();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadIssues() async {
    try {
      final data =
      await IssueService.fetchIssuesByArea(widget.politicianArea);

      setState(() {
        issues = data; // 🔥 already IssueModel list
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load issues";
        isLoading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Issue Overview"),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.list), text: "List"),
            Tab(icon: Icon(Icons.map), text: "Map"),
            Tab(icon: Icon(Icons.category), text: "Categories"),
          ],
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return Center(child: Text(errorMessage!));
    }

    if (issues.isEmpty) {
      return const Center(child: Text("No issues reported in this area"));
    }

    return TabBarView(
      controller: _tabController,
      children: [
        _listView(),
        _mapViewPlaceholder(),
        _categoryView(),
      ],
    );
  }

  // ================= LIST VIEW =================
  Widget _listView() {
    return ListView.builder(
      itemCount: issues.length,
      itemBuilder: (context, index) {
        final issue = issues[index];
        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: Icon(
              Icons.report_problem,
              color: issue.aiPriority == "High Impact"
                  ? Colors.red
                  : Colors.orange,
            ),
            title: Text(issue.title),
            subtitle: Text(
              "${issue.category} • ${issue.area}\nSeverity: ${issue.severity}",
            ),
            trailing: issue.aiPriority == "High Impact"
                ? const Chip(
              label: Text("AI PRIORITY"),
              backgroundColor: Colors.redAccent,
            )
                : null,
          ),
        );
      },
    );
  }

  // ================= MAP VIEW (Placeholder) =================
  Widget _mapViewPlaceholder() {
    return const Center(
      child: Text(
        "Map View Coming Soon\n(Google Maps + Heatmap)",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16),
      ),
    );
  }

  // ================= CATEGORY ANALYSIS =================
  Widget _categoryView() {
    final Map<String, int> categoryCount = {};

    for (var issue in issues) {
      categoryCount[issue.category] =
          (categoryCount[issue.category] ?? 0) + 1;
    }

    return ListView(
      children: categoryCount.entries.map((e) {
        return ListTile(
          leading: const Icon(Icons.category),
          title: Text(e.key),
          trailing: CircleAvatar(
            child: Text(e.value.toString()),
          ),
        );
      }).toList(),
    );
  }
}
