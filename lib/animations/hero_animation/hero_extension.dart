  import 'package:flutter/material.dart';

  extension HeroExtension on Widget {
    Widget withHeroTag(Object tag) {
      return Hero(
        tag: tag,
        flightShuttleBuilder: (flightContext, animation, flightDirection, fromHeroContext, toHeroContext) {
          switch (flightDirection) {
            case HeroFlightDirection.push:
              return ScaleTransition(
                scale: animation.drive(Tween<double>(begin: 1.0, end: 1.0)),
                child: Material(
                  color: Colors.transparent,
                  child: fromHeroContext.widget,
                ),
              );
            case HeroFlightDirection.pop:
              return ScaleTransition(
                scale: animation.drive(Tween<double>(begin:1.0, end: 1.0)),
                child: Material(
                  color: Colors.transparent,
                  child: toHeroContext.widget,
                ),
              );
          }
        },
        child: this,
      );
    }
  }
