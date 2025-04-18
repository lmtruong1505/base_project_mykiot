part of base_mykiot;

class BaseLoading extends StatelessWidget {
  const BaseLoading({super.key, this.color, this.size});

  final Color? color;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: LoadingAnimationWidget.fourRotatingDots(
        color: color ?? mainColor,
        size: size ?? sp32,
      ),
    );
  }
}
