//
//  D5PwdToolTableView.m
//  D2PwdBook
//
//  Created by xzkj on 2024/3/11.
//

#import "D5PwdToolTableView.h"
#import "D5PwdToolCell.h"
#import "D5PwdPrefixHeader.h"

@interface D5PwdToolTableView () <UITableViewDataSource, UITableViewDelegate>

@property(strong, nonatomic) NSArray<NSString *> *cellTitles;

@end

static NSString *ToolCellReuseId = @"cell";

@implementation D5PwdToolTableView

#pragma mark - getter
- (instancetype)init {
    if (self = [super initWithFrame:CGRectZero style:UITableViewStylePlain]) {
        [self setUpUI];
        
        self.delegate = self;
        self.dataSource = self;
        self.allowsSelection = NO;//不允许cell点击
        
        [self registerClass:D5PwdToolCell.class forCellReuseIdentifier:ToolCellReuseId];
    }
    return self;
}

#pragma mark - getter
- (NSArray *)cellTitles {
    return @[NSLocalizedString(@"大写字母", nil),
             NSLocalizedString(@"小写字母", nil),
             NSLocalizedString(@"符号", nil),
             NSLocalizedString(@"数字", nil)];
}

#pragma mark - table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}
//行数
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.cellTitles.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    D5PwdToolCell *cell = [self dequeueReusableCellWithIdentifier:ToolCellReuseId];
    cell.textLabel.text = self.cellTitles[indexPath.row];
    if (indexPath.row == 0 || indexPath.row == 1) {
        cell.btn.on = YES;
    }
    cell.btn.tag = indexPath.row;
    return cell;
}

#pragma mark - table view deleget
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return ZOOM(56);
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return ZOOM(1);
}

#pragma mark - setUp

- (void)setUpUI {
    //self.backgroundColor = [UIColor blueColor];
    self.backgroundColor = KEEPASS_COLOR_BACKGROUND;
    
    self.showsHorizontalScrollIndicator = NO;
    self.showsVerticalScrollIndicator = NO;
    self.alwaysBounceVertical = YES;
    self.separatorStyle = UITableViewCellSeparatorStyleNone;
}
@end
