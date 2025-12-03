import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/Utils/commonimages.dart';
import 'package:thakker_housing/widgets/TextWithAsterisk.dart';

class CustomMultiSelectDropdown extends StatefulWidget {
  final List<String> items;
  final List<String> selectedItems;
  final ValueChanged<List<String>> onChanged;
  final String hintText;
  final String labelText;
  final bool isMandatory;

  const CustomMultiSelectDropdown({
    super.key,
    required this.items,
    required this.selectedItems,
    required this.onChanged,
    required this.hintText,
    required this.labelText,
    this.isMandatory = true,
  });

  @override
  State<CustomMultiSelectDropdown> createState() =>
      _CustomMultiSelectDropdownState();
}

class _CustomMultiSelectDropdownState extends State<CustomMultiSelectDropdown>
    with SingleTickerProviderStateMixin {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  final GlobalKey _key = GlobalKey();
  bool _isOpen = false;

  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  /// Temporary list for selection
  late List<String> _tempSelectedItems;

  @override
  void initState() {
    super.initState();
    _tempSelectedItems = List.from(widget.selectedItems);

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
  }

  @override
  void didUpdateWidget(covariant CustomMultiSelectDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    _tempSelectedItems = List.from(widget.selectedItems);
  }

  void _toggleDropdown() {
    if (_isOpen) {
      _removeDropdown();
    } else {
      _tempSelectedItems = List.from(widget.selectedItems);
      _showDropdown();
    }
  }

  void _showDropdown() {
    final RenderBox renderBox =
        _key.currentContext!.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);
    final screenHeight = MediaQuery.of(context).size.height;

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          left: offset.dx,
          top: offset.dy + size.height,
          width: size.width,
          child: CompositedTransformFollower(
            link: _layerLink,
            offset: Offset(0, size.height + 4),
            showWhenUnlinked: false,
            child: Material(
              color: Colors.transparent,
              child: SlideTransition(
                position: _slideAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: StatefulBuilder(
                    builder: (context, setOverlayState) {
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        constraints: BoxConstraints(
                          maxHeight: screenHeight * 0.25, // 30% of screen height
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Select All
                           widget.items.length==0?Container():  CheckboxListTile(
                              dense: true,
                              visualDensity: VisualDensity.compact,
                               activeColor: CommonColors.blue,
                              contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                              controlAffinity: ListTileControlAffinity.leading,
                              title: const Text(
                                "Select All",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              value: _tempSelectedItems.length == widget.items.length,
                              onChanged: (value) {
                                setOverlayState(() {
                                  if (value == true) {
                                    _tempSelectedItems = List.from(widget.items);
                                  } else {
                                    _tempSelectedItems.clear();
                                  }
                                });
                                widget.onChanged(List.from(_tempSelectedItems));
                              },
                            ),
                            const Divider(height: 1),

                            // List of items
                            Expanded(
                              child: ListView.builder(
                                padding: EdgeInsets.zero,
                                itemCount: widget.items.length,
                                itemBuilder: (context, index) {
                                  final item = widget.items[index];
                                  final isSelected =
                                      _tempSelectedItems.contains(item);
                                  return CheckboxListTile(
                                    dense: true,
                                    activeColor: CommonColors.blue,
                                    visualDensity: VisualDensity.compact,
                                    contentPadding:
                                        const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                                    controlAffinity: ListTileControlAffinity.leading,
                                    title: Text(item),
                                    value: isSelected,
                                    onChanged: (value) {
                                      setOverlayState(() {
                                        if (value == true) {
                                          _tempSelectedItems.add(item);
                                        } else {
                                          _tempSelectedItems.remove(item);
                                        }
                                      });
                                      widget.onChanged(List.from(_tempSelectedItems));
                                    },
                                  );
                                },
                              ),
                            ),

                           

                            // Done button
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: _removeDropdown,
                                child: const Text("Done",style: TextStyle(color: CommonColors.blue),),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
    _controller.forward();
    setState(() => _isOpen = true);
  }

  void _removeDropdown() {
    if (!_isOpen) return;
    _controller.reverse().then((_) {
      _overlayEntry?.remove();
      _overlayEntry = null;
      setState(() => _isOpen = false);
    });
  }

  @override
  void dispose() {
    _removeDropdown();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String displayText = widget.selectedItems.isEmpty
        ? widget.hintText
        : widget.selectedItems.join(", ");

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWithAsterisk(
            text: widget.labelText,
            isAstrick: widget.isMandatory,
          ),
          const SizedBox(height: 8),
          CompositedTransformTarget(
            link: _layerLink,
            child: GestureDetector(
              onTap: _toggleDropdown,
              child: Container(
                key: _key,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: _isOpen
                        ? CommonColors.blue
                        : CommonColors.background,
                  ),
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        displayText,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: widget.selectedItems.isEmpty
                              ? CommonColors.hintGrey
                              : Colors.black,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    _isOpen
                        ? SvgPicture.asset(
                            CommonImagePath.dropup,
                            color: CommonColors.blue,
                          )
                        : SvgPicture.asset(
                            CommonImagePath.dropdown,
                            color: CommonColors.blue,
                          ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
