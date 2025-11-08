import 'dart:async';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import '/theme/theme.dart';
import '/utils/utils.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  late String _currentTime;
  late String _currentDay;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(const Duration(seconds: 30), (timer) {
      _updateTime();
    });
  }

  void _updateTime() {
    final now = DateTime.now();
    _currentTime = DateFormat('hh:mm a').format(now);
    _currentDay = DateFormat('EEEE').format(now);
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
      appBar: kIsMobile
          ? AppBar(
              title: const Text("Dashboard"),
              backgroundColor: AppColors.primary,
              elevation: 0,
              scrolledUnderElevation: 1,
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Iconsax.notification),
                ),
              ],
            )
          : null,
      body: SafeArea(
        // Use a LayoutBuilder to determine the available width
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Define a breakpoint for mobile/desktop layout
            final bool isDesktop = constraints.maxWidth >= 768;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _UpdateBanner(isDesktop: isDesktop),
                  const SizedBox(height: 20),
                  _WelcomeHeader(
                    currentTime: _currentTime,
                    currentDay: _currentDay,
                    isDesktop: isDesktop,
                  ),
                  const SizedBox(height: 20),
                  if (isDesktop)
                    // Desktop: Two-column layout
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Expanded(flex: 1, child: _LeftColumn()),
                        const SizedBox(width: 16),
                        Expanded(
                          flex: 2,
                          child: _RightColumn(isDesktop: isDesktop),
                        ),
                      ],
                    )
                  else
                    // Mobile: Single-column layout
                    Column(
                      children: [
                        const _LeftColumn(), // Renders its children in a column
                        _RightColumn(
                          isDesktop: isDesktop,
                        ), // Renders its children in a column
                      ],
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// --- MAIN LAYOUT WIDGETS ---

/// The left column, containing profile, shift, birthdays, etc.
class _LeftColumn extends StatelessWidget {
  const _LeftColumn();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ProfileCard(),
        _SectionTitle("Shift Schedule"),
        _ShiftScheduleCard(),
        _SectionTitle("Birthdays"),
        _BirthdayCard(),
        _SectionTitle("Employee Appreciations"),
        _InfoCard(
          child: _EmptyInfo(Icons.emoji_events_outlined, "-No records found-"),
        ),
        _SectionTitle("On Leave Today"),
        _InfoCard(
          child: _EmptyInfo(
            Icons.format_list_bulleted_rounded,
            "-No records found-",
          ),
        ),
        _SectionTitle("On Work From Home Today"),
        _InfoCard(
          child: _EmptyInfo(
            Icons.format_list_bulleted_rounded,
            "-No records found-",
          ),
        ),
        _SectionTitle("Joinings & Work Anniversary"),
        _InfoCard(
          child: _EmptyInfo(
            Icons.format_list_bulleted_rounded,
            "-No records found-",
          ),
        ),
        _SectionTitle("Notice Period Employees"),
        _InfoCard(
          child: _EmptyInfo(
            Icons.format_list_bulleted_rounded,
            "-No records found-",
          ),
        ),
        _SectionTitle("Probation List"),
        _InfoCard(
          child: _EmptyInfo(
            Icons.format_list_bulleted_rounded,
            "-No records found-",
          ),
        ),
        _SectionTitle("Internship List"),
        _InfoCard(
          child: _EmptyInfo(
            Icons.format_list_bulleted_rounded,
            "-No records found-",
          ),
        ),
        _SectionTitle("Certification"),
        _InfoCard(
          child: _EmptyInfo(
            Icons.format_list_bulleted_rounded,
            "-No records found-",
          ),
        ),
      ],
    );
  }
}

/// The right column, containing tasks, projects, timelogs, etc.
class _RightColumn extends StatelessWidget {
  final bool isDesktop;
  const _RightColumn({required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _QuickAccessCards(isDesktop: isDesktop),
        const SizedBox(height: 16),
        const _SectionTitle("Week Timelogs"),
        const _WeekTimelogsCard(),
        const SizedBox(height: 16),
        const _SectionTitle("My Task"),
        const _MyTasksCard(),
        const SizedBox(height: 16),
        const _SectionTitle("Tickets"),
        const _TicketsCard(),
        const SizedBox(height: 16),
        const _SectionTitle("My Calender"),
        const _MyCalendarCard(),
        const SizedBox(height: 16),
        const _SectionTitle("Notices"),
        const _NoticesCard(),
      ],
    );
  }
}

// --- EXTRACTED WIDGETS ---

/// A simple banner to show app updates.
class _UpdateBanner extends StatelessWidget {
  final bool isDesktop;
  const _UpdateBanner({required this.isDesktop});

  Widget _buildContent() {
    final bannerContent = Row(
      children: [
        const Icon(Icons.new_releases, color: AppColors.blue),
        const SizedBox(width: 8),
        const Text(
          "New update available",
          style: TextStyle(color: Colors.black87),
        ),
        const SizedBox(width: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: Colors.amber[600],
            borderRadius: BorderRadius.circular(6),
          ),
          child: const Text(
            "v5.3.81",
            style: TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );

    final updateButton = ElevatedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.update, size: 18),
      label: const Text("Update Now"),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green[600],
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );

    if (isDesktop) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [bannerContent, updateButton],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [bannerContent, const SizedBox(height: 8), updateButton],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.blue50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.blue100),
      ),
      child: _buildContent(),
    );
  }
}

/// The header showing "Welcome" and the clock-in button.
class _WelcomeHeader extends StatelessWidget {
  const _WelcomeHeader({
    required this.currentTime,
    required this.currentDay,
    required this.isDesktop,
  });

  final String currentTime;
  final String currentDay;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final timeWidget = Column(
      crossAxisAlignment: isDesktop
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          currentTime,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(currentDay, style: const TextStyle(color: Colors.grey)),
      ],
    );

    final clockInButton = ElevatedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.access_time, size: 18),
      label: const Text("Clock In"),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.blue,
        foregroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );

    const welcomeText = Text(
      "Welcome Joe",
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    );

    if (isDesktop) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          welcomeText,
          Row(children: [timeWidget, const SizedBox(width: 12), clockInButton]),
        ],
      );
    } else {
      // On mobile, stack them
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          welcomeText,
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [timeWidget, clockInButton],
          ),
        ],
      );
    }
  }
}

/// The card displaying user profile information.
class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context) {
    return const _InfoCard(
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, size: 40, color: AppColors.white),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Joe",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                ),
                SizedBox(height: 10),
                Text(
                  "Senior Functional Consultant",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                SizedBox(height: 10),
                Text(
                  "Employee ID: 43",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The card displaying the weekly shift schedule.
class _ShiftScheduleCard extends StatelessWidget {
  const _ShiftScheduleCard();

  List<DateTime> _getCurrentWeekDates() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    return List.generate(7, (i) => startOfWeek.add(Duration(days: i)));
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  String _getCurrentWeekRange() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1)); // Monday
    final endOfWeek = startOfWeek.add(const Duration(days: 6)); // Sunday
    final formatter = DateFormat('dd MMM');
    return "Week: ${formatter.format(startOfWeek)} - ${formatter.format(endOfWeek)}";
  }

  @override
  Widget build(BuildContext context) {
    return _InfoCard(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "(${_getCurrentWeekRange()})",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                ),
                if (kIsMobile) // Only show this button on mobile
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.schedule, size: 18),
                    label: const Text("Employee Shift"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple[400],
                      foregroundColor: AppColors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 2,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            // Use SingleChildScrollView to prevent overflow if table is too wide
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowHeight: 0,
                horizontalMargin: 28,
                columnSpacing: 40,
                dataRowMinHeight: 38,
                dataRowMaxHeight: 45,
                columns: const [
                  DataColumn(label: SizedBox()), // empty headers
                  DataColumn(label: SizedBox()),
                  DataColumn(label: SizedBox()),
                ],
                rows: _getCurrentWeekDates().map((dayData) {
                  final dateStr = DateFormat('dd-MM-yyyy').format(dayData);
                  final dayName = DateFormat('EEEE').format(dayData);
                  final isSunday = dayData.weekday == DateTime.sunday;
                  final isToday = _isSameDay(dayData, DateTime.now());

                  return DataRow(
                    color: WidgetStateProperty.all(
                      isSunday
                          ? Colors.red.shade50
                          : isToday
                          ? AppColors.blue50
                          : AppColors.white,
                    ),
                    cells: [
                      DataCell(
                        Text(
                          dateStr,
                          style: TextStyle(
                            fontWeight: isToday
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: isSunday ? Colors.red : Colors.black87,
                          ),
                        ),
                      ),
                      DataCell(
                        Text(
                          dayName,
                          style: TextStyle(
                            fontWeight: isToday
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: isSunday ? Colors.red : Colors.black87,
                          ),
                        ),
                      ),
                      DataCell(
                        Text(
                          isSunday ? "Sunday" : "--",
                          style: TextStyle(
                            fontStyle: isSunday
                                ? FontStyle.italic
                                : FontStyle.normal,
                            color: isSunday ? Colors.red : Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The card displaying upcoming birthdays.
class _BirthdayCard extends StatelessWidget {
  const _BirthdayCard();

  @override
  Widget build(BuildContext context) {
    return _InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _birthdayRow("Joe", "05 Nov", "2 weeks after", imageUrl: ""),
          _birthdayRow("Jan", "10 Dec", "1 month after", imageUrl: ""),
          _birthdayRow("Jim", "15 Jan", "3 months after", imageUrl: ""),
        ],
      ),
    );
  }

  // Helper widget for a single birthday row
  Widget _birthdayRow(
    String name,
    String date,
    String note, {
    String? imageUrl,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.blue100,
            backgroundImage: (imageUrl != null && imageUrl.isNotEmpty)
                ? NetworkImage(imageUrl)
                : null,
            child: (imageUrl == null || imageUrl.isEmpty)
                ? const Icon(Icons.person, color: AppColors.blue, size: 20)
                : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.pink.shade50,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              date,
              style: TextStyle(
                fontSize: 12,
                color: Colors.pink.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              note,
              style: TextStyle(
                fontSize: 12,
                color: Colors.green.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The "Tasks" and "Projects" cards, responsive.
class _QuickAccessCards extends StatelessWidget {
  final bool isDesktop;
  const _QuickAccessCards({required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    final taskCard = _taskCard("Tasks", Icons.list_alt, 0, 0);
    final projectCard = _projectCard("Projects", Icons.layers, 0, 0);

    if (isDesktop) {
      return Row(
        children: [
          Expanded(child: taskCard),
          const SizedBox(width: 16),
          Expanded(child: projectCard),
        ],
      );
    } else {
      return Column(
        children: [taskCard, const SizedBox(height: 16), projectCard],
      );
    }
  }

  // Sub-widget for the Task card
  Widget _taskCard(String title, IconData icon, int pending, int overdue) =>
      _InfoCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 48, color: Colors.orange),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatusItem("Pending", pending, AppColors.blue),
                      _StatusItem("Overdue", overdue, Colors.red),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  // Sub-widget for the Project card
  Widget _projectCard(String title, IconData icon, int progress, int overdue) =>
      _InfoCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.deepPurple[400]!.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 48, color: Colors.deepPurple[400]),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatusItem("In Progress", progress, Colors.orange),
                      _StatusItem("Overdue", overdue, Colors.red),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

/// The card showing weekly timelogs.
class _WeekTimelogsCard extends StatelessWidget {
  const _WeekTimelogsCard();

  String _getCurrentWeekRange() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1)); // Monday
    final endOfWeek = startOfWeek.add(const Duration(days: 6)); // Sunday
    final formatter = DateFormat('dd MMM');
    return "Week: ${formatter.format(startOfWeek)} - ${formatter.format(endOfWeek)}";
  }

  String _getCurrentDay() {
    return DateFormat(
      'E',
    ).format(DateTime.now()).substring(0, 2); // "Mo", "Tu", etc.
  }

  @override
  Widget build(BuildContext context) {
    final currentDay = _getCurrentDay();
    final days = ["Mo", "Tu", "We", "Th", "Fr", "Sa", "Su"];

    return _InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              _getCurrentWeekRange(),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Use a Wrap to allow days to wrap on smaller screens if needed
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: days
                    .map(
                      (d) => CircleAvatar(
                        radius: 14,
                        backgroundColor: d == currentDay
                            ? AppColors.blue
                            : Colors.grey.shade300,
                        child: Text(
                          d,
                          style: TextStyle(
                            color: d == currentDay
                                ? AppColors.white
                                : Colors.black54,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  "0s This Week",
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            height: 6,
            decoration: BoxDecoration(
              color: Colors.redAccent,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Duration: 0s", style: TextStyle(color: Colors.grey)),
              Text("Break: 0s", style: TextStyle(color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}

/// The card showing the user's tasks.
class _MyTasksCard extends StatelessWidget {
  const _MyTasksCard();

  @override
  Widget build(BuildContext context) {
    return const _InfoCard(
      child: Column(
        children: [
          _TableHeader(["Task#", "Task", "Status", "Due Date"]),
          SizedBox(height: 30),
          _EmptyInfo(Icons.format_list_bulleted_rounded, "-No records found-"),
        ],
      ),
    );
  }
}

/// The card showing the user's tickets.
class _TicketsCard extends StatelessWidget {
  const _TicketsCard();

  @override
  Widget build(BuildContext context) {
    return const _InfoCard(
      child: Column(
        children: [
          _TableHeader([
            "Tickets#",
            "Ticket Subject",
            "Status",
            "Requested On",
          ]),
          SizedBox(height: 30),
          _EmptyInfo(Icons.format_list_numbered_rounded, "-No records found-"),
        ],
      ),
    );
  }
}

/// The card displaying the user's calendar.
class _MyCalendarCard extends StatelessWidget {
  const _MyCalendarCard();

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final weekEnd = weekStart.add(const Duration(days: 6));

    final weekRange =
        "${DateFormat('MMM dd').format(weekStart)} - ${DateFormat('dd, yyyy').format(weekEnd)}";

    return _InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
            ),
            // Use Wrap for responsiveness
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _navButton(Icons.chevron_left),
                    _navButton(Icons.chevron_right),
                    const SizedBox(width: 8),
                    _calendarTextButton("today"),
                  ],
                ),
                Text(
                  weekRange,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _calendarViewButton("month"),
                    _calendarViewButton("week"),
                    _calendarViewButton("day"),
                    _calendarViewButton("list", active: true),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Sunday",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    Text(
                      DateFormat(
                        'MMMM dd, yyyy',
                      ).format(weekStart.add(const Duration(days: 6))),
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.blue50,
                    border: Border.all(color: AppColors.blue100),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.blue,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          "12:00 AM",
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(Icons.star, color: AppColors.blue, size: 18),
                      const SizedBox(width: 8),
                      const Text(
                        "Sunday",
                        style: TextStyle(
                          color: AppColors.blue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Calendar sub-widgets
  Widget _navButton(IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(6),
      ),
      child: IconButton(
        icon: Icon(icon, size: 18, color: Colors.grey.shade700),
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 36, minHeight: 32),
        onPressed: () {},
      ),
    );
  }

  Widget _calendarTextButton(String text) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, color: Colors.black87),
      ),
    );
  }

  Widget _calendarViewButton(String text, {bool active = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: active ? Colors.black : AppColors.transparent,
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          color: active ? AppColors.white : Colors.black87,
        ),
      ),
    );
  }
}

/// The card displaying company notices.
class _NoticesCard extends StatelessWidget {
  const _NoticesCard();

  @override
  Widget build(BuildContext context) {
    final notices = [
      {"date": "05", "month": "Nov", "title": "Gentle Reminder"},
      {
        "date": "07",
        "month": "Nov",
        "title": "Incentive For Project Completion",
      },
      {"date": "07", "month": "Nov", "title": "Dashboard Application"},
    ];

    return _InfoCard(
      child: Column(
        children: notices
            .map(
              (n) => Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 4,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.grey.shade300,
                              width: 1,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                n["month"]!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                n["date"]!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            n["title"]!,
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: Colors.black87,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (n != notices.last)
                    Divider(height: 1, color: Colors.grey.shade200),
                ],
              ),
            )
            .toList(),
      ),
    );
  }
}

// --- SHARED HELPER WIDGETS ---

/// A standardized card container.
class _InfoCard extends StatelessWidget {
  final Widget child;
  const _InfoCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.15),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// A standardized title for a section.
class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 16,
          color: Colors.black87,
        ),
      ),
    );
  }
}

/// A standardized widget for showing a "pending" or "overdue" count.
class _StatusItem extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const _StatusItem(this.label, this.count, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "$count",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}

/// A standardized widget for showing a table header.
class _TableHeader extends StatelessWidget {
  final List<String> headers;
  const _TableHeader(this.headers);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: headers
          .map(
            (h) => Expanded(
              child: Text(
                h,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

/// A standardized widget for showing an "empty" state.
class _EmptyInfo extends StatelessWidget {
  final IconData icon;
  final String text;

  const _EmptyInfo(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.grey[400], size: 50),
            const SizedBox(height: 16),
            Text(text, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
